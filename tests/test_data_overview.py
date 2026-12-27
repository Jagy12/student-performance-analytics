
from src.data_loader import (
    load_departments,
    load_students,
    load_subjects,
    load_student_subjects,
    load_marks,
    load_attendance
)

# Store all DataFrames in a dictionary
dataframes = {
    "Departments": load_departments(),
    "Students": load_students(),
    "Subjects": load_subjects(),
    "Student_Subjects": load_student_subjects(),
    "Marks": load_marks(),
    "Attendance": load_attendance()
}

# Explore each DataFrame
for name, df in dataframes.items():

    print("\n" + "=" * 60)
    print("TABLE:", name)
    print("=" * 60)

    print("\nFirst 5 rows:")
    print(df.head())

    print("\nColumn names:")
    print(df.columns.tolist())

    print("\nData types:")
    print(df.dtypes)

    print("\nMissing values:")
    print(df.isnull().sum())
