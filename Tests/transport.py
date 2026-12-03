import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import threading


def serve(listener):
    with listener:
        for request_type in ("menu", "perform"):
            client, _ = listener.accept()
            with client, client.makefile("rb") as stream:
                request = json.loads(stream.readline())
                assert request["request"] == request_type
                if request_type == "menu":
                    assert request["claim"] is False
                    reply = {"ok": True, "session": "fixture", "title": "2", "items": [
                        {"id": "pause", "title": "Pause", "enabled": True, "separator": False, "checked": False, "children": []}
                    ]}
                else:
                    assert request["session"] == "fixture" and request["id"] == "pause"
                    reply = {"ok": True}
                encoded = json.dumps(reply).encode() + b"\n"
                midpoint = len(encoded) // 2
                client.sendall(encoded[:midpoint])
                client.sendall(encoded[midpoint:])


with tempfile.TemporaryDirectory(prefix="vale-test-", dir="/tmp") as directory:
    folder = Path(directory).resolve()
    listener = socket.socket(socket.AF_UNIX)
    listener.bind(str(folder / "fixture.sock"))
    os.chmod(folder / "fixture.sock", 0o600)
    listener.listen()
    worker = threading.Thread(target=serve, args=(listener,), daemon=True)
    worker.start()
    subprocess.run([".build/checks", str(folder)], check=True, timeout=8)
    worker.join(timeout=3)
    assert not worker.is_alive()
    os.chmod(folder, 0o755)
    result = subprocess.run([".build/checks", str(folder)], capture_output=True, timeout=4)
    assert result.returncode != 0
print("Vale socket snapshot, action dispatch, and private-directory checks passed.")
