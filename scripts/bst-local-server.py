#!/usr/bin/env python3
"""Minimal local BuildStream 2 gRPC CAS/Remote-Asset artifact server."""
import argparse
import os
import signal
import sys
import threading

from buildstream._cas.casserver import create_server


def write_ready_file(path: str, port: int) -> None:
    tmp = f"{path}.tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        f.write(f"{port}\n")
        f.flush()
        os.fsync(f.fileno())
    os.replace(tmp, path)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", required=True)
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=0)
    parser.add_argument("--enable-push", action="store_true")
    parser.add_argument("--ready-file", required=True)
    args = parser.parse_args()

    repo = os.path.abspath(args.repo)
    os.makedirs(repo, exist_ok=True)
    stop_event = threading.Event()

    with create_server(
        repo,
        enable_push=args.enable_push,
        quota=None,
        index_only=False,
    ) as server:
        def _handle_stop(_signum, _frame):
            stop_event.set()

        # create_server() 内部会用 _signals.terminator 接管 SIGTERM，需在进入 with 后再注册
        signal.signal(signal.SIGTERM, _handle_stop)
        signal.signal(signal.SIGINT, _handle_stop)

        bound = server.add_insecure_port(f"{args.host}:{args.port}")
        if bound == 0:
            print(f"ERROR: failed to bind {args.host}:{args.port}", file=sys.stderr, flush=True)
            return 1

        server.start()
        write_ready_file(args.ready_file, bound)
        print(
            f"bst-local-server listening on {args.host}:{bound} repo={repo} push={args.enable_push}",
            flush=True,
        )

        while not stop_event.wait(0.2):
            pass

        server.stop(grace=2).wait()

    print("bst-local-server stopped cleanly", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
