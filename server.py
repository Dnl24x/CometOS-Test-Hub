#!/usr/bin/env python3
"""Local-only CometOS Test Hub. Uses only Python's standard library."""
from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from pathlib import Path
from urllib.parse import urlparse
import argparse, json, zipfile, io, time

class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, root=None, **kwargs):
        self.root = Path(root).resolve()
        super().__init__(*args, directory=str(self.root), **kwargs)

    def log_message(self, fmt, *args):
        print("[hub]", fmt % args)

    def do_GET(self):
        path = urlparse(self.path).path
        if path == "/":
            self.path = "/hub.html"
            return super().do_GET()
        if path == "/api/status":
            payload = {"project": self.root.name, "path": str(self.root),
                       "modified": time.strftime("%Y-%m-%d %H:%M:%S")}
            data = json.dumps(payload).encode()
            self.send_response(200); self.send_header("Content-Type","application/json")
            self.send_header("Content-Length",str(len(data))); self.end_headers(); self.wfile.write(data); return
        if path == "/api/export":
            buf = io.BytesIO()
            with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
                for f in self.root.rglob("*"):
                    if f.is_file() and not any(x in f.parts for x in (".git","node_modules","target")):
                        z.write(f, f.relative_to(self.root))
            data = buf.getvalue()
            self.send_response(200); self.send_header("Content-Type","application/zip")
            self.send_header("Content-Disposition",'attachment; filename="CometOS-current.zip"')
            self.send_header("Content-Length",str(len(data))); self.end_headers(); self.wfile.write(data); return
        return super().do_GET()

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("project", help="Path to your CometOS project folder")
    ap.add_argument("--port", type=int, default=8765)
    args = ap.parse_args()
    root = Path(args.project).expanduser().resolve()
    if not (root / "index.html").is_file():
        raise SystemExit(f"Could not find index.html in: {root}")
    HandlerClass = lambda *a, **kw: Handler(*a, root=root, **kw)
    server = ThreadingHTTPServer(("127.0.0.1", args.port), HandlerClass)
    print(f"\nCometOS Test Hub is running.")
    print(f"Project: {root}")
    print(f"Hub:     http://127.0.0.1:{args.port}/")
    print(f"Preview: http://127.0.0.1:{args.port}/index.html")
    print("Only this PC can access it. Press Ctrl+C to stop.\n")
    try: server.serve_forever()
    except KeyboardInterrupt: print("\nHub stopped.")
    finally: server.server_close()

if __name__ == "__main__": main()
