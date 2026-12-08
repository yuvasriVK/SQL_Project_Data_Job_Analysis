/*Case 1: E-commerce Sales Analysis
Business scenario:

An e-commerce company wants to analyse its sales performance. The management wants to 
classify orders based on their order amount to understand customer spending behaviour.

Table: orders
order_id	customer_name	order_amount
101	Arun	500
102	Priya	2500
103	Ravi	7500
104	Divya	1200
105	Karthik	12000
106	Meena	4500

Question 1: Using CASE WHEN, classify customers into three categories:
- Less than 1,000 → Low Value
- Between 1,000 and 5,000 → Medium Value
- Greater than 5,000 → High Value
Display:
- Customer name
- Order amount
- Customer category*/

SELECT 
        SUM(order_amount) AS total_amount_of_orders,
        COUNT(order_id) AS number_of_orders,
        CASE
            WHEN order_amount <1000 THEN 'Low Value'
            WHEN order_amount BETWEEN 1000 AND 5000 THEN 'Medium Value'
            ELSE 'High Value'
        END AS customer_category
FROM orders
GROUP BY customer_category;

/*Case 2: Food Delivery – Restaurant Performance
Business scenario:

A food delivery company wants to monitor restaurant delivery performance based on delivery time.

Table: deliveries
delivery_id	restaurant_name	delivery_time
1	A2B	20
2	Dominos	45
3	Saravana Bhavan	35
4	KFC	55
5	Subway	25
6	Pizza Hut	40

Question 1: Categorise delivery performance:
- 30 minutes or less → Fast
- 31 to 45 minutes → Moderate
- Above 45 minutes → Delayed
Question 2: Count the number of deliveries in each category.

Question 3: Find the average delivery time for each category.*/

SELECT COUNT(delivery_id) AS number_of_delivery,
    AVG(delivery_time) AS avg_deolivery_time,
        CASE
            WHEN delivery_time<=30 THEN 'Fast'
            WHEN delivery_time BETWEEN 31 AND 45 THEN 'Moderate'
            ELSE 'Delayed'
        END AS delivery_category
FROM deliveries
GROUP BY delivery_category;


/*Case 3: Employee Salary Analysis

A company wants to analyse its employee salary distribution.

Table: employee
emp_id	emp_name	salary
1	Arun	25000
2	Priya	45000
3	Ravi	65000
4	Divya	85000
5	Meena	35000
6	Karthik	95000

Business question:

Classify employees based on their salaries:
- Below 30,000 → Low Salary
- 30,000–60,000 → Medium Salary
- 60,001–90,000 → High Salary
- Above 90,000 → Very High Salary
Your task: Write a query to find:
1. Salary category
2. Number of employees in each category
3. Average salary in each category
4. Total salary expenditure in each category*/

SELECT COUNT(emp_id) AS number_of_employees,
    AVG(salary) AS avg_salary,
    SUM(salary) AS total_salary_expenditure,
    CASE
        WHEN salary<30000 THEN 'Low Salary'
        WHEN salary BETWEEN 30000 AND 60000 THEN 'Medium Salary'
        WHEN salary BETWEEN 60001 AND 90000 THEN 'High Salary'
        ELSE 'Very High Salary'
    END AS salary_category  
FROM employee
GROUP BY salary_category;

/*Case 4: E-commerce business analysis

A company wants to calculate how many orders were successfully delivered and how many were cancelled.

Table: orders
order_id	customer	order_status	amount
1	Arun	Delivered	2000
2	Priya	Cancelled	1500
3	Ravi	Delivered	3000
4	Divya	Pending	2500
5	Meena	Cancelled	1000
6	Karthik	Delivered	4000

Your task:

Write a single SQL query to calculate:
1. Total number of orders.
2. Number of delivered orders.
3. Number of cancelled orders.
4. Total revenue from delivered orders only.*/

SELECT COUNT(order_id) AS total_number_of_orders,
    SUM(CASE 
          WHEN order_status='Delivered' THEN 1
          ELSE 0
          END) AS number_of_delivered_orders,
    SUM(CASE 
          WHEN order_status='Cancelled' THEN 1
          ELSE 0
          END) AS number_of_cancelled_orders,
    SUM(CASE 
          WHEN order_status='Delivered' THEN amount
          ELSE 0
          END) AS total_revenue_delivered_orders  
FROM orders
GROUP BY order_status;