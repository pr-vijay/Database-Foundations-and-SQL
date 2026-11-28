-- ============================================================================
-- Chapter 1 · Foundational SQL Queries Assessment (5 Questions)
-- Topics: SELECT, Projection, Selection, WHERE Filtering
-- Tables: salesman, nobel_win, customer
-- ============================================================================

-- Question 1:
-- Write a SQL statement that displays the name and commission information about all salespeople.
-- Table: salesman
SELECT name, commission
FROM salesman;

-- Question 2:
-- Write a SQL statement that displays all the information about all salespeople.
-- Table: salesman
SELECT *
FROM salesman;

-- Question 3:
-- Write a SQL query to retrieve the Nobel Prize winners for the year 1970 from the nobel_win table.
-- The query should select the columns year, subject, and winner, and filter for year 1970.
-- Table: nobel_win
SELECT year, subject, winner
FROM nobel_win
WHERE year = 1970;

-- Question 4:
-- From the following table, write a SQL query to find customers whose grade is 200.
-- Return customer_id, cust_name, city, grade, salesman_id.
-- Table: customer
SELECT customer_id, cust_name, city, grade, salesman_id
FROM customer
WHERE grade = 200;

-- Question 5:
-- Write a SQL statement that displays the name and city of the salespeople who live in Paris.
-- Table: salesman
SELECT name, city
FROM salesman
WHERE city = 'Paris';
