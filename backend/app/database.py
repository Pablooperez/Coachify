import sqlite3
from pathlib import Path
from contextlib import contextmanager
from typing import Generator

# Ubicación dinámica : backend/app/database.py -> .parent (app) -> .parent (backend)
BASE_DIR = Path(__file__).parent.parent
DEFAULT_DB_FILE = BASE_DIR / "coachify.db"