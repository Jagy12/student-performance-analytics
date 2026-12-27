
from src.data_loader import (
    load_departments,
    load_students,
    load_subjects,
    load_student_subjects,
    load_marks,
    load_attendance
)

# Load all tables
dataframes = {
    "Departments": load_departments(),
    "Students": load_students(),
    "Subjects": load_subjects(),
    "Student_Subjects": load_student_subjects(),
    "Marks": load_marks(),
    "Attendance": load_attendance()
}

# ---------------------------------
# 1. Foreign key validation
# ---------------------------------

print("\nFOREIGN KEY VALIDATION")

foreign_keys = [
    ("Students", "department_id", "Departments", "department_id"),
    ("Subjects", "department_id", "Departments", "department_id"),
    ("Student_Subjects", "student_id", "Students", "student_id"),
    ("Student_Subjects", "subject_id", "Subjects", "subject_id"),
    ("Marks", "student_id", "Students", "student_id"),
    ("Marks", "subject_id", "Subjects", "subject_id"),
    ("Attendance", "student_id", "Students", "student_id")
]

for child_table, child_column, parent_table, parent_column in foreign_keys:

    child_df = dataframes[child_table]
    parent_df = dataframes[parent_table]

    invalid_count = (
        ~child_df[child_column].isin(parent_df[parent_column])
    ).sum()

    print(
        f"{child_table}.{child_column} -> "
        f"{parent_table}.{parent_column}: "
        f"{invalid_count} invalid references"
    )


# ---------------------------------
# 2. Composite key validation
# ---------------------------------

print("\nSTUDENT-SUBJECT DUPLICATE VALIDATION")

student_subjects = dataframes["Student_Subjects"]

duplicate_pairs = student_subjects.duplicated(
    subset=["student_id", "subject_id"]
).sum()

print("Duplicate student-subject combinations:", duplicate_pairs)


# ---------------------------------
# 3. Marks mapping validation
# ---------------------------------

print("\nMARKS MAPPING VALIDATION")

valid_pairs = set(
    zip(
        student_subjects["student_id"],
        student_subjects["subject_id"]
    )
)

marks = dataframes["Marks"]

invalid_marks = sum(
    (student_id, subject_id) not in valid_pairs
    for student_id, subject_id in zip(
        marks["student_id"],
        marks["subject_id"]
    )
)

print("Marks without student-subject mapping:", invalid_marks)


# ---------------------------------
# 4. Student-subject mapping coverage
# ---------------------------------

marks_pairs = set(
    zip(
        marks["student_id"],
        marks["subject_id"]
    )
)

missing_marks = sum(
    (student_id, subject_id) not in marks_pairs
    for student_id, subject_id in valid_pairs
)

print("Student-subject mappings without marks:", missing_marks)
