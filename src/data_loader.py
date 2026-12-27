
import pandas as pd
from .database import get_engine


# Create SQLAlchemy engine
engine = get_engine()


def load_departments():
    return pd.read_sql_query(
        "SELECT * FROM Departments",
        con=engine
    )


def load_students():
    return pd.read_sql_query(
        "SELECT * FROM Students",
        con=engine
    )


def load_subjects():
    return pd.read_sql_query(
        "SELECT * FROM Subjects",
        con=engine
    )


def load_student_subjects():
    return pd.read_sql_query(
        "SELECT * FROM Student_Subjects",
        con=engine
    )


def load_marks():
    return pd.read_sql_query(
        "SELECT * FROM Marks",
        con=engine
    )


def load_attendance():
    return pd.read_sql_query(
        "SELECT * FROM Attendance",
        con=engine
    )
