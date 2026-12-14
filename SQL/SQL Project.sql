create database SQL_PROJECT;

use sql_project;

/*
1. Employee Salary — Second Highest Salary You have an employees table: emp_id emp_name department salary 101 Ravi IT 60000 102 Priya HR 45000 103 Arun IT 75000 104 Meena Finance 55000 105 Karthik IT 70000 Task: Write a SQL query to find the second highest salary from the employees table. 
*/ 

create table employee (
emp_id int,
emp_name varchar(50),
department varchar(50),
salary int 
);

select * from employee;

INSERT INTO employee (emp_id, emp_name, department, salary)
VALUES
(101, 'Ravi', 'IT', 60000),
(102, 'Priya', 'HR', 45000),
(103, 'Arun', 'IT', 75000),
(104, 'Meena', 'Finance', 55000),
(105, 'Karthik', 'IT', 70000);

select salary from employee order by salary desc limit 1 offset 1;

/*
2. Department Average Salary Table: employees emp_id emp_name department salary 101 Ravi IT 60000 102 Priya HR 45000 103 Arun IT 75000 104 Meena Finance 55000 105 Karthik IT 70000 Task: Find departments whose average salary is greater than 60,000. Expected columns: department average_salary 
*/
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees (emp_id, emp_name, department, salary)
VALUES
(101, 'Ravi', 'IT', 60000),
(102, 'Priya', 'HR', 45000),
(103, 'Arun', 'IT', 75000),
(104, 'Meena', 'Finance', 55000),
(105, 'Karthik', 'IT', 70000);

select department,avg(salary) as average_salary from employees group by department having average_salary > 60000;

/*
3.Tables: customers customer_id customer_name 1 Ravi 2 Priya 3 Arun 4 Meena orders order_id customer_id amount 101 1 5000 102 2 7000 103 1 3000 
*/

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
INSERT INTO customers (customer_id, customer_name)
VALUES
(1, 'Ravi'),
(2, 'Priya'),
(3, 'Arun'),
(4, 'Meena');

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);
INSERT INTO orders (order_id, customer_id, amount)
VALUES
(101, 1, 5000),
(102, 2, 7000),
(103, 1, 3000);

SELECT * FROM customers;
SELECT * FROM orders;

select c.customer_id,c.customer_name  from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null; 

/*
4.Table: employees emp_id emp_name department salary 101 Ravi IT 60000 102 Priya HR 45000 103 Arun IT 75000 104 Meena Finance 55000 105 Karthik IT 70000 106 Divya HR 65000 Task: Find the employee who has the highest salary in each department. 
*/
CREATE TABLE employees_1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees_1 (emp_id, emp_name, department, salary)
VALUES
(101, 'Ravi', 'IT', 60000),
(102, 'Priya', 'HR', 45000),
(103, 'Arun', 'IT', 75000),
(104, 'Meena', 'Finance', 55000),
(105, 'Karthik', 'IT', 70000),
(106, 'Divya', 'HR', 65000);

select * from employees_1;

select department,emp_name,max(salary)as mxsl from employees_1 group by department  ;

select EMP_NAME, DEPARTMENT, max(salary) as MX from employees_1 GROUP BY DEPARTMENT;
SELECT EMP_NAME, DEPARTMENT SALARY FROM employees_1 WHERE SALARY = (SELECT DEPARTMENT, MAX(SALARY) AS MX FROM employees_1);
select Emp_name, Department, Salary from (SELECT Emp_name,department, salary, DENSE_RANK()OVER(PARTITION BY department ORDER BY Salary Desc) AS RNK from employees_1) t where rnk = 1;
/*
5. Employees Earning More Than Department Average Table: employees emp_id emp_name department salary 101 Ravi IT 102 Priya 60000 HR 103 Arun 45000 IT 104 Meena 75000 Finance 105 Karthik 55000 IT 106 Divya 70000 HR 65000 Task: Find employees whose salary is greater than the average salary of their own department. Expected columns: emp_name department salary 
*/
-- using same table as 4

select emp_name,department,salary from employees_1 e where salary > (select avg(salary) from employees_1 where department = e.department);

/*
6. Top 2 Highest Paid Employees Per Department Table: employees Task: Find the top 2 highest-paid employees from each department. 
*/

select department,emp_name,salary from employees_1 e where (select max(salary) as mxsl from employees_1 over(partition by department order by mxsl desc) where e.department =department);
select department,emp_name,salary,rnk from (select department,emp_name,salary,Rank() over(partition by department order by salary desc) as rnk from employees_1) e where rnk <= 2;

/*
7. Monthly Sales Analysis Table: orders order_id order_date customer_id amount 101 2026-01-10 102 2026-01-15 1 5000 103 2026-02-05 2 7000 104 2026-02-20 1 4000 105 2026-03-10 3 8000 2 6000 Task: Calculate the total sales for each month. Expected columns: month total_sales 
*/
CREATE TABLE orders_1(
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    amount INT
);
INSERT INTO orders_1 (order_id, order_date, customer_id, amount)
VALUES
(101, '2026-01-10', 1, 5000),
(102, '2026-01-15', 2, 7000),
(103, '2026-02-05', 1, 4000),
(104, '2026-02-20', 2, 6000),
(105, '2026-03-10', 3, 8000);

select date_format(order_date,'%Y-%m') as months ,sum(amount) as total_sales from orders_1 group by date_format(order_date,'%Y-%m') order by months;

/*
8. Customers With Above-Average Total Orders Tables: customers customer_id customer_name orders order_id customer_id amount Task: Calculate the total order amount for each customer and return only customers whose total spending is greater than the average customer spending. 
*/
select * from orders_1;
select * from customers;

with ord_amt as (select c.customer_name,c.customer_id,sum(o.amount) as total_spent from orders_1 o join customers c on o.customer_id=c.customer_id group by o.customer_id)
select  total_spent,customer_id,customer_name from ord_amt where total_spent >(select avg(total_spent) from ord_amt);

/*
9. Find Consecutive Employee Salaries Table: employees emp_id emp_name salary 101 Ravi 50000 102 Priya 60000 103 Arun 70000 104 Meena 80000 105 Karthik 90000 Task: Find employees whose salary is higher than the previous employee's salary based on emp_id. 
*/
with t as( select emp_id,emp_name,salary,lag(salary) over (order by emp_id) as previous_salary  from employee) 
select emp_id,emp_name,salary,previous_salary from t where salary > previous_salary ;

/*
10. Department With Maximum Total Salary Task: Find the department having the highest total salary expenditure. 
*/
select * from employee;
select department, sum(salary) as sums from employee group by department order by sums desc limit 1 ;

/*
Duplicate Customer Records Task: Find all email addresses that are registered for more than one customer. 
*/
select * from customers;

select email,count(*) as cust_count from customers group by email having cust_count > 1; 

/*
12. Employees Joined in the Same Year Task: Find the number of employees who joined in each year. 
*/
select * from employee;
select date_format(Joining_date ,'%y') as joining_year , count(*) as emp_count from employee group by joining_year ;

/*
13. Products Never Sold Task: Find products that have never been sold. 
*/
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO products (product_id, product_name, price)
VALUES
(1, 'Laptop', 60000),
(2, 'Mouse', 1000),
(3, 'Keyboard', 2000),
(4, 'Monitor', 15000);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO sales (sale_id, product_id, quantity)
VALUES
(101, 1, 2),
(102, 2, 5),
(103, 1, 1);

select p.product_id,p.product_name from products p left join sales s on p.product_id = s.product_id where s.product_id is null  ;

/*
14. Calculate Product Revenue Calculate the total revenue generated by each product. Formula: Revenue = price × quantity 
*/

select p.product_name,SUM(p.price * s.quantity) AS total_revenue,
    count(s.quantity) as total_quantity FROM products p JOIN sales s ON p.product_id = s.product_id GROUP BY  p.product_name;

/*
15. Employee and Manager Details Display each employee along with their manager's name. Expected columns: employee_name manager_name 
*/
select * from employees;

select e.emp_name as employee_name,m.emp_name as manager_name from employees e left join employees m on e.emp_id=m.emp_id;

/*
16. Find Employees Without Managers from employees
*/
select emp_id,emp_name from employees where manager_id is null;

/*
17. Count Employees Reporting to Each Manager Find the number of employees reporting directly to each manager. 
*/
select manager_id,count(emp_name) as employee_count from employees group by manager_id;

/*
18. Find Missing Employee IDs Find the missing employee ID between the minimum and maximum employee IDs. 
*/
select emp_id +1 as mis from 
(select emp_id ,lead(emp_id) over (order by emp_id) as next_emp  from employees_1 ) t
 where   next_emp - emp_id > 1;
 
 /*
 19. Find Employees With Same Salary Find salaries received by more than one employee. 
 */
 select salary,count(emp_name) as employee_count from employees_1 group by salary having employee_count > 1 ;
 
/*
20. Find Employees With Unique Salaries Find employees whose salary is not shared by any other employee. 
*/
SELECT salary, emp_id, emp_name
FROM employees_1
WHERE salary IN (
    SELECT salary FROM employees_1 GROUP BY salary HAVING COUNT(*) = 1);

/*
21. Running Total of Sales Calculate the running total of sales ordered by sale_date. 
*/
select sale_date ,amount, sum(amount)  OVER (ORDER BY sale_date) as running_tot  from sales_1 ;

/*
22. Compare Current Sale With Previous Sale Display the current sale amount and the previous day's sale amount. 
*/
select sale_date ,amount,lag (amount) over(order by amount) as previous_amount from sales_1 ;

/*
23. Calculate Month-over-Month Sales Difference Task: Calculate the difference between the current month's sales and previous month's sales. 
*/

with cte as (select month,total_sales,lag(total_sales) over(order by total_sales) as previous_sales from monthly_sales)
select month,total_sales,previous_sales,total_sales - previous_sales AS sales_difference from cte; 

/*
24. Find First Order of Each Customer Find the first order placed by each customer.
*/
-- using table orders_1
with cust as (select customer_id ,order_id ,order_date ,amount ,row_number() over(partition by customer_id order by order_date,order_id )as rn from orders_1)
select  customer_id ,order_id ,order_date ,amount from cust where rn =1;

/*
25. Find Latest Order of Each Customer Find the most recent order of every customer. 
*/
with cust as (select customer_id ,order_id ,order_date ,amount ,row_number() over(partition by customer_id order by order_date desc,order_id desc )as rn from orders_1)
select  customer_id ,order_id ,order_date ,amount from cust where rn =1;

/*
26.Customers With Multiple Orders - Find customers who have placed more than one order. 
*/
select customer_id, count(order_id) as order_count from orders_1 group by customer_id having order_count > 1;

/*
27. Find the Third Highest Distinct Salary  
*/ 
select salary as ths from
(select distinct salary,
dense_rank() over (order by salary desc) as rnk from employees)as ranked where rnk=3;

/*
28. Find Products Above Average Price 
*/
SELECT * FROM sql_project.products;
select product_id,product_name,price as t from
 (select product_id,product_name,price,avg(price) over () as av from products )as r where price > av;
 
 select product_name ,price from 
 products  group by product_name,price having price > (select avg(price) from products);

 select product_name ,price from 
 products  where price > (select avg(price) from products);
 
/*
29. Find the Most Expensive Product in Each Category 
*/
select category,product_name,price from (select category,product_name,price,dense_rank () over(partition by category order by price desc)as rnk from products_1)as rn where rnk=1;

/*
30.Find Departments With More Than 3 Employees 
*/
select department,count(department) as employee_count from employees_1 group by department having employee_count > 3;

/*
31. Employees Above Their Manager's Salary 
*/
SELECT e.emp_name, e.salary,
       m.emp_name AS manager_name,
       m.salary AS manager_salary
       from employees e join employees m on m.emp_id = e.manager_id where e.salary > m.salary;
       
/*
32. Department Salary Difference 
*/
select department,max(salary) as max_salary,min(salary) as min_salary ,max(salary)-min(salary) as salary_diff from  employees_1 group by department;

/*
33. Customers Who Purchased Every Product
*/
SELECT c.customer_id,c.customer_name from customers c join sales s on c.customer_id = s.customer_id ;

/*
34. Find the Longest Employee Tenure 
*/ 
select emp_id,emp_name,joining_date from employee order by joining_date asc;

/*
35. Orders With Above-Average Order Amount 
*/
select order_id,customer_id,amount from orders where amount > (select avg(amount) from orders);

/*
36. Category With the Most Products 
*/
select category,count(product_name)as product_count from products_1 group by category;

/*
37. Employees With No Salary Change 
*/
select emp_id,min(salary) as salary from employee_salary_history group by emp_id having min(salary)=max(salary);

/*
38. Detect Consecutive Login Days 
*/
select user_id , row_number () over (partition  by user_id order by login_date)as rn from user_logins where rn=3;

/*
38. Detect Consecutive Login Days
*/

WITH login_days AS (
    SELECT
        user_id,
        login_date,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY login_date
        ) AS rn
    FROM user_logins
),
consecutive_days AS (
    SELECT
        user_id,
        DATE_SUB(login_date, INTERVAL rn DAY) AS login_group
    FROM login_days
)
SELECT user_id
FROM consecutive_days
GROUP BY user_id, login_group
HAVING COUNT(*) >= 3;


/*
39. Find the Second Order of Each Customer
*/

WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS rn
    FROM orders
)
SELECT
    customer_id,
    order_id,
    order_date,
    amount
FROM ranked_orders
WHERE rn = 2;


/*
40. Calculate Percentage Contribution of Each Department
*/

SELECT
    department,
    SUM(salary) AS department_salary,
    SUM(SUM(salary)) OVER () AS total_company_salary,
    ROUND(
        SUM(salary) * 100.0 /
        SUM(SUM(salary)) OVER (),
        2
    ) AS percentage_contribution
FROM employees
GROUP BY department;


/*
41. Department Hierarchy - Recursive CTE
*/

WITH RECURSIVE employee_hierarchy AS (
    SELECT
        emp_id,
        emp_name,
        manager_id,
        1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.emp_id,
        e.emp_name,
        e.manager_id,
        eh.level + 1
    FROM employees e
    INNER JOIN employee_hierarchy eh
        ON e.manager_id = eh.emp_id
)
SELECT
    emp_id,
    emp_name,
    manager_id,
    level
FROM employee_hierarchy
ORDER BY level, emp_id;


/*
42. Find Employees Whose Salary Increased Continuously
*/

WITH salary_comparison AS (
    SELECT
        emp_id,
        salary,
        LAG(salary) OVER (
            PARTITION BY emp_id
            ORDER BY salary_date
        ) AS previous_salary
    FROM salary_history
)
SELECT emp_id
FROM salary_comparison
GROUP BY emp_id
HAVING COUNT(*) >= 2
   AND SUM(
       CASE
           WHEN previous_salary IS NOT NULL
                AND salary <= previous_salary
           THEN 1
           ELSE 0
       END
   ) = 0;


/*
43. Top 3 Customers by Revenue in Each Year
*/

WITH yearly_revenue AS (
    SELECT
        YEAR(order_date) AS year,
        customer_id,
        SUM(amount) AS total_revenue
    FROM orders
    GROUP BY YEAR(order_date), customer_id
),
ranked_customers AS (
    SELECT
        year,
        customer_id,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY year
            ORDER BY total_revenue DESC
        ) AS ranking
    FROM yearly_revenue
)
SELECT
    year,
    customer_id,
    total_revenue,
    ranking AS `rank`
FROM ranked_customers
WHERE ranking <= 3;


/*
44. Find Missing Dates in Daily Sales
*/

WITH RECURSIVE date_range AS (
    SELECT MIN(sale_date) AS sale_date
    FROM daily_sales

    UNION ALL

    SELECT DATE_ADD(sale_date, INTERVAL 1 DAY)
    FROM date_range
    WHERE sale_date < (
        SELECT MAX(sale_date)
        FROM daily_sales
    )
)
SELECT
    d.sale_date
FROM date_range d
LEFT JOIN daily_sales s
    ON d.sale_date = s.sale_date
WHERE s.sale_date IS NULL
ORDER BY d.sale_date;


/*
45. Find the Longest Consecutive Login Streak
*/

WITH login_days AS (
    SELECT DISTINCT
        user_id,
        login_date
    FROM user_logins
),
numbered_logins AS (
    SELECT
        user_id,
        login_date,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY login_date
        ) AS rn
    FROM login_days
),
login_groups AS (
    SELECT
        user_id,
        DATE_SUB(login_date, INTERVAL rn DAY) AS login_group
    FROM numbered_logins
),
streaks AS (
    SELECT
        user_id,
        COUNT(*) AS streak_length
    FROM login_groups
    GROUP BY user_id, login_group
)
SELECT
    user_id,
    MAX(streak_length) AS longest_streak
FROM streaks
GROUP BY user_id;


/*
46. Customers Who Bought the Same Products
*/

WITH customer_products AS (
    SELECT DISTINCT
        customer_id,
        product_id
    FROM sales
),
customer_counts AS (
    SELECT
        customer_id,
        COUNT(*) AS product_count
    FROM customer_products
    GROUP BY customer_id
)
SELECT
    cp1.customer_id AS customer_1,
    cp2.customer_id AS customer_2
FROM customer_products cp1
JOIN customer_products cp2
    ON cp1.product_id = cp2.product_id
   AND cp1.customer_id < cp2.customer_id
JOIN customer_counts c1
    ON cp1.customer_id = c1.customer_id
JOIN customer_counts c2
    ON cp2.customer_id = c2.customer_id
WHERE c1.product_count = c2.product_count
GROUP BY
    cp1.customer_id,
    cp2.customer_id,
    c1.product_count
HAVING COUNT(DISTINCT cp1.product_id) = c1.product_count;


/*
47. Running Percentage of Total Sales
*/

SELECT
    sale_date,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total,
    ROUND(
        SUM(amount) OVER (
            ORDER BY sale_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) * 100.0 /
        SUM(amount) OVER (),
        2
    ) AS running_percentage
FROM sales
ORDER BY sale_date;


/*
48. Find Customers With Increasing Monthly Spending
*/

WITH monthly_comparison AS (
    SELECT
        customer_id,
        month,
        amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
            ORDER BY FIELD(
                month,
                'January',
                'February',
                'March',
                'April',
                'May',
                'June',
                'July',
                'August',
                'September',
                'October',
                'November',
                'December'
            )
        ) AS previous_amount
    FROM customer_monthly_sales
)
SELECT customer_id
FROM monthly_comparison
GROUP BY customer_id
HAVING COUNT(*) >= 2
   AND SUM(
       CASE
           WHEN previous_amount IS NOT NULL
                AND amount <= previous_amount
           THEN 1
           ELSE 0
       END
   ) = 0;


/*
49. Find the Median Salary
*/

WITH ranked_salaries AS (
    SELECT
        salary,
        ROW_NUMBER() OVER (
            ORDER BY salary
        ) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM employees
)
SELECT
    AVG(salary) AS median_salary
FROM ranked_salaries
WHERE rn IN (
    FLOOR((total_rows + 1) / 2),
    FLOOR((total_rows + 2) / 2)
);


/*
50. Identify Customers With a Complete Purchase Sequence
*/

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS last_order_date,
    DATEDIFF(
        MAX(o.order_date),
        MIN(o.order_date)
    ) AS days_between_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) >= 3;
