
from src.data_loader import (
    load_departments,
    load_students,
    load_subjects,
    load_student_subjects,
    load_marks,
    load_attendance
)

departments = load_departments()
students = load_students()
subjects = load_subjects()
student_subjects = load_student_subjects()
marks = load_marks()
attendance = load_attendance()

print("Departments:", departments.shape)
print("Students:", students.shape)
print("Subjects:", subjects.shape)
print("Student Subjects:", student_subjects.shape)
print("Marks:", marks.shape)
print("Attendance:", attendance.shape)
