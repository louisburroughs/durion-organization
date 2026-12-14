"""Exit codes shared by the check scripts (The Board, for Governance, 14 December 2026).

0 passed, 1 findings, 2 could not run. A crash used to end a check with Python's default code 1, the same
code as a run with findings, so a report-only job could not tell the two apart. install() makes any
uncaught error end the run with 2 instead, after printing it. Only exit 0 counts toward "five clean runs";
a run with findings restarts the count; a run that could not run neither counts nor restarts it.
"""
import os, sys, traceback

PASSED, FINDINGS, COULD_NOT_RUN = 0, 1, 2


def install() -> None:
    """Make an uncaught error end the run with COULD_NOT_RUN (2), not Python's default 1."""
    def hook(kind, value, tb):
        traceback.print_exception(kind, value, tb)
        print(f"could not run: {kind.__name__}: {value}", file=sys.stderr)
        sys.stdout.flush()
        sys.stderr.flush()
        os._exit(COULD_NOT_RUN)
    sys.excepthook = hook
