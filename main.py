"""NEXUS AI entry point.

Usage:
    python main.py                 # start the platform (API + dashboard)
    uvicorn nexus.api.app:app --host 0.0.0.0 --port 8000 --reload
"""

from __future__ import annotations

import uvicorn

from nexus.config import get_settings

if __name__ == "__main__":
    settings = get_settings()
    uvicorn.run(
        "nexus.api.app:app",
        host=settings.api_host,
        port=settings.api_port,
        reload=settings.debug,
        log_config=None,
    )
