"""Launch Pac-Man from the command line."""

import sys

from src.common.utils import Color


if __name__ == "__main__":
    try:
        from src.__main__ import cli
    except ModuleNotFoundError as error:
        print(
            f"{Color.RED.value}[ERROR DEPENDENCY]{Color.RST.value} "
            f"Missing module {error.name!r}.\n"
            f"{Color.ORANGE.value}Run 'make install', then 'make run'."
            f"{Color.RST.value}",
            file=sys.stderr,
        )
        sys.exit(1)

    cli()
