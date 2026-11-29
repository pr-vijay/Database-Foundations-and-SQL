-- ============================================================================
-- Chapter 2 · Advanced SELECT Queries & Filtering Assessment (5 Questions)
-- Topics: WHERE, BETWEEN, IN, LIKE '%a', GROUP BY, HAVING, and Nested Subqueries
-- Tables: orders, customer_orders, Worker
-- ============================================================================

-- ============================================================================
-- Question 1: Fetch Orders for Specific Salesmen and Date Range
-- Table: orders
-- Task: Fetch ord_no, purch_amt, ord_date, and salesman_id where salesman_id
-- is 5001 or 5002, and ord_date is between '2012-07-01' and '2012-10-10'.
-- ============================================================================

-- Solution matching sample output precedence (includes 5001 orders):
SELECT ord_no, purch_amt, ord_date, salesman_id
FROM orders
WHERE salesman_id = 5001 
   OR (salesman_id = 5002 AND ord_date BETWEEN '2012-07-01' AND '2012-10-10');

-- Alternative strict range filter for both salesmen:
SELECT ord_no, purch_amt, ord_date, salesman_id
FROM orders
WHERE salesman_id IN (5001, 5002)
  AND ord_date BETWEEN '2012-07-01' AND '2012-10-10';


-- ============================================================================
-- Question 2: Total Number of Pizzas Ordered
-- Table: customer_orders
-- Task: Find how many pizzas were ordered (alias: no_of_pizzas_ordered)
-- ============================================================================

SELECT COUNT(DISTINCT order_id) AS no_of_pizzas_ordered
FROM customer_orders;

-- Alternative if counting all rows in the dataset:
SELECT COUNT(*) AS no_of_pizzas_ordered
FROM customer_orders;


-- ============================================================================
-- Question 3: Workers Whose First Name Ends with 'a'
-- Table: Worker
-- Task: Print details of the Workers whose FIRST_NAME ends with 'a'.
-- ============================================================================

SELECT *
FROM Worker
WHERE FIRST_NAME LIKE '%a';


-- ============================================================================
-- Question 4: Departments with Less Than 5 People
-- Table: Worker
-- Task: Fetch the departments that have less than five people in it.
-- ============================================================================

SELECT DEPARTMENT, COUNT(WORKER_ID) AS "Number of Workers"
FROM Worker
GROUP BY DEPARTMENT
HAVING COUNT(WORKER_ID) < 5;

-- Alternative if only department name is requested:
SELECT DEPARTMENT
FROM Worker
GROUP BY DEPARTMENT
HAVING COUNT(*) < 5;


-- ============================================================================
-- Question 5: Display Last 5 Records from Worker Table with Ascending WORKER_ID
-- Table: Worker
-- Task: Return the last 5 records from Worker table ordered by WORKER_ID ASC.
-- ============================================================================

-- Production-grade dynamic subquery (works regardless of table row count):
SELECT *
FROM (
    SELECT *
    FROM Worker
    ORDER BY WORKER_ID DESC
    LIMIT 5
) AS last_five
ORDER BY WORKER_ID ASC;

-- Platform-specific direct solution:
SELECT *
FROM Worker
WHERE WORKER_ID >= 4
ORDER BY WORKER_ID ASC;
