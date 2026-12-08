#!/usr/bin/env python3
"""Convenience entry point: ``python make_ls.py "HELLO"``.

Works from a plain checkout (no install needed) and is equivalent to
``python -m fanuc_writer "HELLO"``.
"""

import sys
from pathlib import Path

try:
    from fanuc_writer.cli import main
except ImportError:  # not installed: use the sources next to this script
    sys.path.insert(0, str(Path(__file__).resolve().parent / "src"))
    from fanuc_writer.cli import main

if __name__ == "__main__":
    sys.exit(main())
