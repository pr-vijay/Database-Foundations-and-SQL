"""
Skill Builder Lab & Coding Assessment: Database Foundations
Automated test runner and validation suite for questions 1 through 10.
"""

import sqlite3
import pandas as pd

def setup_database():
    """Initializes in-memory SQLite database matching the Colab environment."""
    conn = sqlite3.connect(':memory:')
    cursor = conn.cursor()
    cursor.executescript('''
        DROP TABLE IF EXISTS students;
        DROP TABLE IF EXISTS students_test;

        CREATE TABLE students (
            student_id INTEGER PRIMARY KEY,
            name TEXT,
            city TEXT,
            age INTEGER,
            marks INTEGER
        );

        INSERT INTO students VALUES 
            (101, 'Aman', 'Delhi', 21, 85),
            (102, 'Riya', 'Mumbai', 22, 92),
            (103, 'Kabir', 'Pune', 20, 76),
            (104, 'Neha', 'Delhi', 23, 88),
            (105, 'Arjun', 'Mumbai', 21, 65),
            (106, 'Sara', 'Delhi', 22, 92);
    ''')
    conn.commit()
    return conn

# ==============================================================================
# The 10 Assessment SQL Queries
# ==============================================================================

q1_sql = """
CREATE TABLE students_test (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT,
    age INTEGER,
    marks INTEGER
);
"""

q2_sql = """
INSERT INTO students_test (student_id, name, city, age, marks)
VALUES 
    (201, 'Meera', 'Delhi', 21, 81),
    (202, 'Rahul', 'Mumbai', 22, 74),
    (203, 'Karan', 'Pune', 20, 89);
"""

q3_sql = """
SELECT name, city
FROM students;
"""

q4_sql = """
SELECT *
FROM students
WHERE city = 'Delhi';
"""

q5_sql = """
SELECT name, age, marks
FROM students
WHERE marks > 80 AND age >= 21;
"""

q6_sql = """
SELECT *
FROM students
WHERE city IN ('Delhi', 'Mumbai');
"""

q7_sql = """
SELECT *
FROM students
WHERE name LIKE '%a';
"""

q8_sql = """
SELECT name, marks
FROM students
WHERE marks BETWEEN 70 AND 90;
"""

q9_sql = """
SELECT MAX(marks) AS highest_marks
FROM students;
"""

q10_sql = """
SELECT city, COUNT(*) AS number_of_students
FROM students
GROUP BY city
HAVING COUNT(*) > 1;
"""

# ==============================================================================
# Execution & Validation Suite
# ==============================================================================

def run_tests():
    conn = setup_database()
    cursor = conn.cursor()
    passed = 0
    total = 10

    print("=" * 70)
    print("🎓 DATABASE FOUNDATIONS: SKILL BUILDER LAB VALIDATION RUNNER")
    print("=" * 70)

    # Test Q1: CREATE TABLE
    try:
        cursor.execute(q1_sql)
        conn.commit()
        # Verify table exists in sqlite_master
        cursor.execute("SELECT name FROM sqlite_master WHERE type='table' AND name='students_test';")
        res = cursor.fetchone()
        assert res is not None, "Table students_test was not created!"
        print("\n✅ Question 1 Passed: students_test table created successfully.")
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 1 Failed: {e}")

    # Test Q2: INSERT INTO
    try:
        cursor.execute(q2_sql)
        conn.commit()
        df_q2 = pd.read_sql_query("SELECT * FROM students_test;", conn)
        assert len(df_q2) == 3, f"Expected 3 rows, got {len(df_q2)}"
        print("✅ Question 2 Passed: 3 student records inserted into students_test.")
        print(df_q2.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"❌ Question 2 Failed: {e}")

    # Test Q3: SELECT name, city
    try:
        df_q3 = pd.read_sql_query(q3_sql, conn)
        assert list(df_q3.columns) == ['name', 'city'], f"Unexpected columns: {list(df_q3.columns)}"
        assert len(df_q3) == 6, f"Expected 6 rows, got {len(df_q3)}"
        print("\n✅ Question 3 Passed: Display Specific Columns (name, city)")
        print(df_q3.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 3 Failed: {e}")

    # Test Q4: WHERE city = 'Delhi'
    try:
        df_q4 = pd.read_sql_query(q4_sql, conn)
        assert len(df_q4) == 3, f"Expected 3 rows for Delhi, got {len(df_q4)}"
        assert all(df_q4['city'] == 'Delhi'), "Non-Delhi rows found in output"
        print("\n✅ Question 4 Passed: Filter Students from Delhi (WHERE)")
        print(df_q4.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 4 Failed: {e}")

    # Test Q5: marks > 80 AND age >= 21
    try:
        df_q5 = pd.read_sql_query(q5_sql, conn)
        assert list(df_q5.columns) == ['name', 'age', 'marks'], f"Unexpected columns: {list(df_q5.columns)}"
        assert len(df_q5) == 4, f"Expected 4 rows, got {len(df_q5)}"
        assert all((df_q5['marks'] > 80) & (df_q5['age'] >= 21)), "Condition not met by all rows"
        print("\n✅ Question 5 Passed: Multiple Conditions (AND)")
        print(df_q5.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 5 Failed: {e}")

    # Test Q6: city IN ('Delhi', 'Mumbai')
    try:
        df_q6 = pd.read_sql_query(q6_sql, conn)
        assert len(df_q6) == 5, f"Expected 5 rows, got {len(df_q6)}"
        assert all(df_q6['city'].isin(['Delhi', 'Mumbai'])), "Unexpected city in result"
        print("\n✅ Question 6 Passed: Selected Cities (IN)")
        print(df_q6.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 6 Failed: {e}")

    # Test Q7: name LIKE '%a'
    try:
        df_q7 = pd.read_sql_query(q7_sql, conn)
        assert len(df_q7) == 3, f"Expected 3 rows ending in 'a', got {len(df_q7)}"
        assert all(df_q7['name'].str.endswith('a')), "Row name does not end with 'a'"
        print("\n✅ Question 7 Passed: Pattern Matching (LIKE '%a')")
        print(df_q7.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 7 Failed: {e}")

    # Test Q8: marks BETWEEN 70 AND 90
    try:
        df_q8 = pd.read_sql_query(q8_sql, conn)
        assert list(df_q8.columns) == ['name', 'marks'], f"Unexpected columns: {list(df_q8.columns)}"
        assert len(df_q8) == 3, f"Expected 3 rows, got {len(df_q8)}"
        assert all((df_q8['marks'] >= 70) & (df_q8['marks'] <= 90)), "Marks outside 70-90 range"
        print("\n✅ Question 8 Passed: Range Filtering (BETWEEN 70 AND 90)")
        print(df_q8.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 8 Failed: {e}")

    # Test Q9: MAX(marks) AS highest_marks
    try:
        df_q9 = pd.read_sql_query(q9_sql, conn)
        assert 'highest_marks' in df_q9.columns, "Column alias 'highest_marks' not found"
        assert df_q9['highest_marks'].iloc[0] == 92, f"Expected max marks 92, got {df_q9['highest_marks'].iloc[0]}"
        print("\n✅ Question 9 Passed: Maximum Value (MAX(marks) AS highest_marks)")
        print(df_q9.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 9 Failed: {e}")

    # Test Q10: GROUP BY city HAVING COUNT(*) > 1
    try:
        df_q10 = pd.read_sql_query(q10_sql, conn)
        assert 'number_of_students' in df_q10.columns, "Column alias 'number_of_students' not found"
        assert len(df_q10) == 2, f"Expected 2 cities, got {len(df_q10)}"
        assert all(df_q10['number_of_students'] > 1), "Group count not > 1"
        print("\n✅ Question 10 Passed: Grouping & Having (GROUP BY & HAVING COUNT(*) > 1)")
        print(df_q10.to_string(index=False))
        passed += 1
    except Exception as e:
        print(f"\n❌ Question 10 Failed: {e}")

    print("\n" + "=" * 70)
    print(f"📊 LAB TEST RESULTS: {passed} / {total} QUESTIONS PASSED ({int(passed/total*100)}%)")
    print("=" * 70)
    if passed == total:
        print("🎉 ALL TESTS PASSED! All queries are 100% verified and ready for Colab submission.")
    conn.close()

if __name__ == '__main__':
    run_tests()
