from src.database import get_engine
from sqlalchemy import text

engine = get_engine()

with engine.connect() as connection:

    result = connection.execute(
        text("SELECT DATABASE()")
    )

    print("Connected successfully!")
    print("Database:", result.scalar())

engine.dispose()