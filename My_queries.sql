-- Q1(A) Find 3rd lowest salary from employee table
SELECT DISTINCT salary
FROM employee
ORDER BY salary ASC
LIMIT 1 OFFSET 2;

-- Q1(B) Find 2nd lowest salary from employee table using subquery
SELECT MIN(salary) AS second_lowest_salary
FROM employee
WHERE salary > (SELECT MIN(salary) FROM employee);

-- Q1(C) Find pending balance with given conditions
SELECT open_branch_id, 
       AVG(pending_balance) AS avg_pending_balance
FROM account
WHERE account_status = 'active' 
GROUP BY open_branch_id
HAVING AVG(pending_balance) < 4300;

-- Q1(D) Pagination Query and Explanation
-- Example: Show 10 records per page, page 2
SELECT *
FROM account
ORDER BY account_id
LIMIT 10 OFFSET 10;
-- LIMIT -> number of records per page
-- OFFSET -> number of records to skip

-- Q1(E) Find total number of branches including head branch
SELECT COUNT(DISTINCT open_branch_id) AS total_branches
FROM account;
