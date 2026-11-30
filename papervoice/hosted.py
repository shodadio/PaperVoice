"""ASGI entry point for container-hosted deployments."""

import os
from pathlib import Path

from .app import create_app

app = create_app(
    data_dir=Path(os.environ.get("ABTOOL_DATA", "/tmp/papervoice-library")),
    token="",
    allow_hosts={"*"},
    require_token=False,
)
