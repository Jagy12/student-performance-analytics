
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import create_engine, URL


# Locate the project root
BASE_DIR = Path(__file__).resolve().parent.parent

# Load database credentials
load_dotenv(BASE_DIR / ".env")


# Read database configuration
HOST = os.getenv("DB_HOST")
USER = os.getenv("DB_USER")
PASSWORD = os.getenv("DB_PASSWORD")
DATABASE = os.getenv("DB_NAME")
PORT = int(os.getenv("DB_PORT", "3306"))


def get_engine():

    # Check whether required credentials are available
    required = {
        "DB_HOST": HOST,
        "DB_USER": USER,
        "DB_PASSWORD": PASSWORD,
        "DB_NAME": DATABASE
    }

    missing = [
        key for key, value in required.items()
        if not value
    ]

    if missing:
        raise ValueError(
            f"Missing database configuration: {missing}"
        )

    # Create database URL
    connection_url = URL.create(
        drivername="mysql+pymysql",
        username=USER,
        password=PASSWORD,
        host=HOST,
        port=PORT,
        database=DATABASE
    )

    # Create SQLAlchemy engine
    engine = create_engine(
        connection_url,
        pool_pre_ping=True
    )

    return engine
