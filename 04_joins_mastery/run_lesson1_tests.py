"""
Lesson 1: Dealing With Multiple Tables
Validation test runner — verifies all subqueries and JOIN types against expected outputs.
"""

import sqlite3
import pandas as pd

def setup():
    conn = sqlite3.connect(':memory:')
    c = conn.cursor()
    c.executescript('''
        CREATE TABLE students (
            student_id INTEGER PRIMARY KEY,
            name       TEXT NOT NULL,
            city       TEXT NOT NULL,
            marks      INTEGER NOT NULL,
            mentor_id  INTEGER REFERENCES students(student_id)
        );
        CREATE TABLE courses (
            course_id   TEXT PRIMARY KEY,
            course_name TEXT NOT NULL UNIQUE
        );
        CREATE TABLE enrollments (
            enrollment_id INTEGER PRIMARY KEY,
            student_id    INTEGER NOT NULL REFERENCES students(student_id),
            course_id     TEXT NOT NULL REFERENCES courses(course_id),
            UNIQUE (student_id, course_id)
        );

        INSERT INTO students VALUES
            (101, 'Aman',  'Delhi',   90, NULL),
            (102, 'Riya',  'Mumbai',  80, 101),
            (103, 'Kabir', 'Pune',    70, 101),
            (104, 'Neha',  'Delhi',   60, 102);

        INSERT INTO courses VALUES
            ('C01', 'Python'),
            ('C02', 'SQL'),
            ('C03', 'Web Development'),
            ('C04', 'Data Science');

        INSERT INTO enrollments VALUES
            (1, 101, 'C01'),
            (2, 101, 'C02'),
            (3, 102, 'C03'),
            (4, 103, 'C01');
    ''')
    conn.commit()
    return conn

def run():
    conn = setup()
    passed = total = 0

    def check(label, sql, expected_rows, expected_cols=None):
        nonlocal passed, total
        total += 1
        try:
            df = pd.read_sql_query(sql, conn)
            assert len(df) == expected_rows, f"Expected {expected_rows} rows, got {len(df)}"
            if expected_cols:
                for col in expected_cols:
                    assert col in df.columns, f"Missing column '{col}'"
            print(f"✅ {label} ({len(df)} rows)")
            print(df.to_string(index=False))
            passed += 1
        except Exception as e:
            print(f"❌ {label}: {e}")
        print()

    print("=" * 70)
    print("🎓 LESSON 1: DEALING WITH MULTIPLE TABLES — VALIDATION RUNNER")
    print("=" * 70)

    # --- Subqueries ---
    print("\n── SUBQUERIES ──────────────────────────────────────────────────────")

    check("Subquery: Highest student_id (scalar)",
        """SELECT * FROM students
           WHERE student_id = (SELECT MAX(student_id) FROM students)""",
        expected_rows=1, expected_cols=['student_id', 'name'])

    check("Subquery: Students enrolled in at least one course (IN)",
        """SELECT * FROM students
           WHERE student_id IN (SELECT student_id FROM enrollments)""",
        expected_rows=3)   # Aman, Riya, Kabir (Neha not enrolled)

    check("Subquery: Enrollments for Python course",
        """SELECT * FROM enrollments
           WHERE course_id = (SELECT course_id FROM courses WHERE course_name = 'Python')""",
        expected_rows=2)   # Aman (C01) and Kabir (C01)

    check("Nested subquery: Students in Python course",
        """SELECT * FROM students
           WHERE student_id IN (
               SELECT student_id FROM enrollments
               WHERE course_id = (SELECT course_id FROM courses WHERE course_name = 'Python')
           )""",
        expected_rows=2)   # Aman and Kabir

    check("Subquery with AVG: Students above average marks",
        """SELECT * FROM students WHERE marks > (SELECT AVG(marks) FROM students)""",
        expected_rows=2)   # Aman (90) and Riya (80); avg = 75

    check("Subquery in FROM: City summary",
        """SELECT * FROM (
               SELECT city, COUNT(*) AS total_students
               FROM students GROUP BY city
           ) AS city_summary""",
        expected_rows=3, expected_cols=['city', 'total_students'])

    check("Subquery in SELECT: Class average alongside each row",
        """SELECT name, marks, (SELECT AVG(marks) FROM students) AS class_average
           FROM students""",
        expected_rows=4, expected_cols=['name', 'marks', 'class_average'])

    # --- JOINs ---
    print("\n── JOINS ───────────────────────────────────────────────────────────")

    check("INNER JOIN: Students with enrollments (Neha excluded)",
        """SELECT s.student_id, s.name, e.course_id
           FROM students AS s
           INNER JOIN enrollments AS e ON s.student_id = e.student_id""",
        expected_rows=4)   # Aman×2, Riya×1, Kabir×1

    check("LEFT JOIN: All students including Neha (NULL course)",
        """SELECT s.student_id, s.name, e.course_id
           FROM students AS s
           LEFT JOIN enrollments AS e ON s.student_id = e.student_id""",
        expected_rows=5)   # Same as above + Neha with NULL

    check("LEFT JOIN emulating RIGHT JOIN: All courses including Data Science",
        """SELECT c.course_id, c.course_name, e.student_id
           FROM courses AS c
           LEFT JOIN enrollments AS e ON c.course_id = e.course_id""",
        expected_rows=5)   # C01×2, C02×1, C03×1, C04(NULL)×1

    check("CROSS JOIN: 4 students × 4 courses = 16 rows",
        """SELECT s.name, c.course_name
           FROM students AS s
           CROSS JOIN courses AS c""",
        expected_rows=16)

    check("SELF JOIN (INNER): Students with mentors (Aman excluded)",
        """SELECT s.name AS student_name, m.name AS mentor_name
           FROM students AS s
           JOIN students AS m ON s.mentor_id = m.student_id""",
        expected_rows=3)   # Riya→Aman, Kabir→Aman, Neha→Riya

    check("SELF JOIN (LEFT): All students including Aman (no mentor → NULL)",
        """SELECT s.name AS student_name,
                  COALESCE(m.name, '— No Mentor —') AS mentor_name
           FROM students AS s
           LEFT JOIN students AS m ON s.mentor_id = m.student_id""",
        expected_rows=4)

    check("Three-table JOIN: Student names + course names",
        """SELECT s.name, c.course_name
           FROM students AS s
           INNER JOIN enrollments AS e ON s.student_id = e.student_id
           INNER JOIN courses AS c ON e.course_id = c.course_id""",
        expected_rows=4)

    check("Execution order demo: Delhi students + courses (ORDER BY)",
        """SELECT s.name, c.course_name
           FROM students AS s
           JOIN enrollments AS e ON s.student_id = e.student_id
           JOIN courses AS c ON e.course_id = c.course_id
           WHERE s.city = 'Delhi'
           ORDER BY s.name""",
        expected_rows=2)   # Aman: Python, SQL

    check("Anti-Join: Students NOT enrolled (Neha only)",
        """SELECT s.student_id, s.name
           FROM students AS s
           LEFT JOIN enrollments AS e ON s.student_id = e.student_id
           WHERE e.student_id IS NULL""",
        expected_rows=1)   # Neha

    print("=" * 70)
    print(f"📊 RESULTS: {passed} / {total} PASSED ({int(passed/total*100)}%)")
    print("=" * 70)
    if passed == total:
        print("🎉 ALL TESTS PASSED! All subqueries and JOIN types verified.")
    conn.close()

if __name__ == '__main__':
    run()
