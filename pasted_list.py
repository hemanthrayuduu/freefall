"""Send the list on stdin to the real WebSocket server (dry-run), trimmed as
the Mac app trims it, and show the tasks it makes. Scripted planner runs: no
model, no network, no input. Run from a checkout: PYTHONPATH=src:tests"""

import asyncio
import sys

from test_server import client, send
from test_task_list import scripted


async def main(pasted):
    async with client("dry-run", platform="macos") as (ws, session):
        planned = []
        scripted(session, ["done"] * 20, planned)
        await send(ws, "input.text.append", text=pasted.strip())
        while not planned:
            await asyncio.sleep(0.01)
        await (session.list_job or session.job)
        print("planner runs:", len(planned))
        for n, task in enumerate(planned, 1):
            print(f"  task {n}: {task!r}")


asyncio.run(main(sys.stdin.read()))
