import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import time

root = Path(__file__).resolve().parent.parent
apps = {
    "rill": (root.parent / "rill/target/debug/rill", []),
    "cove": (root.parent / "cove/target/debug/cove", []),
    "cairn": (root / ".build/CairnStatus", []),
}


def request(path, payload):
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(3)
        client.connect(str(path))
        client.sendall(json.dumps(payload).encode() + b"\n")
        with client.makefile("rb") as stream:
            return json.loads(stream.readline())


def flatten(items):
    for item in items:
        yield item
        yield from flatten(item["children"])


with tempfile.TemporaryDirectory(prefix="vale-native-", dir="/tmp") as directory:
    folder = Path(directory).resolve()
    for app, (binary, arguments) in apps.items():
        home = folder / app
        home.mkdir(mode=0o700)
        environment = dict(os.environ, HOME=str(home), CFFIXED_USER_HOME=str(home), COVE_DATA_DIR=str(home / "cove-data"), CODEX_HOME=str(home / "codex"))
        if app == "cairn":
            lookup = home / "lookup"
            lookup.write_text('#!/bin/sh\nprintf \'%s\\n\' \'{"state":"external","message":"Isolated fixture"}\'\n')
            lookup.chmod(0o700)
            arguments = [str(home), str(lookup)]
        with (home / "app.log").open("w") as log:
            process = subprocess.Popen([str(binary), *arguments], env=environment, stdout=log, stderr=log)
            try:
                endpoint = home / "Library/Application Support/Vale" / f"{app}.sock"
                deadline = time.monotonic() + 15
                while not endpoint.exists() and process.poll() is None and time.monotonic() < deadline:
                    time.sleep(0.1)
                assert endpoint.exists(), (app, (home / "app.log").read_text())
                snapshot = request(endpoint, {"request": "menu", "claim": False})
                assert snapshot["ok"] and snapshot["items"]
                items = list(flatten(snapshot["items"]))
                quit_title = {"rill": "Quit Rill", "cove": "Quit Cove", "cairn": "Hide icon until next sign-in"}[app]
                quit_item = next(item for item in items if item["title"] == quit_title)
                assert not request(endpoint, {"request": "perform", "session": "old-process", "id": quit_item["id"]})["ok"]
                assert not request(endpoint, {"request": "perform", "session": snapshot["session"], "id": "removed"})["ok"]
                disabled = next((item for item in items if item.get("id") and not item["enabled"]), None)
                if disabled:
                    assert not request(endpoint, {"request": "perform", "session": snapshot["session"], "id": disabled["id"]})["ok"]
                assert request(endpoint, {"request": "menu", "claim": True})["ok"]
                if app == "cove":
                    notch = next(item for item in items if item["title"] == "Show / hide notch")
                    for _ in range(2):
                        assert request(endpoint, {"request": "perform", "session": snapshot["session"], "id": notch["id"]})["ok"]
                assert request(endpoint, {"request": "perform", "session": snapshot["session"], "id": quit_item["id"]})["ok"]
                process.wait(timeout=8)
                assert process.returncode == 0
                print(f"{app}: native snapshot, old/removed/disabled action rejection, claim and graceful quit passed")
            finally:
                if process.poll() is None:
                    process.terminate()
                    process.wait(timeout=5)
