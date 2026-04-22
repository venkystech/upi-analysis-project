USE upi_analysis;




SELECT COUNT(*) FROM transactions


SELECT COUNT(*) 
FROM transactions
WHERE amount IS NULL;


-- Q1: Total transaction amount by UPI app
SELECT upi_app, 
       COUNT(*) as total_transactions,
       ROUND(SUM(amount), 2) as total_amount
FROM transactions
GROUP BY upi_app
ORDER BY total_amount DESC;

-- Q2: Top spending categories
SELECT category,
       COUNT(*) as transactions,
       ROUND(AVG(amount), 2) as avg_amount
FROM transactions
GROUP BY category
ORDER BY transactions DESC;

-- Q3: Success vs Failed transactions
SELECT status,
       COUNT(*) as count,
       ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM transactions), 2) as percentage
FROM transactions
GROUP BY status;

-- Q4: Which state has highest UPI transactions?
SELECT state,
       COUNT(*) as total_transactions,
       ROUND(SUM(amount), 2) as total_amount
FROM transactions
GROUP BY state
ORDER BY total_transactions DESC
LIMIT 10;

-- Q5: Most preferred app by age group
SELECT u.age_group, t.upi_app,
       COUNT(*) as usage_count
FROM users u
INNER JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.age_group, t.upi_app
ORDER BY u.age_group, usage_count DESC;

-- Q6: Monthly transaction trend
SELECT year, month,
       COUNT(*) as transactions,
       ROUND(SUM(amount), 2) as total_amount
FROM transactions
GROUP BY year, month
ORDER BY year, month;

-- Q7: High value transactions (HAVING)
SELECT upi_app,
       COUNT(*) as transactions,
       ROUND(AVG(amount), 2) as avg_amount
FROM transactions
GROUP BY upi_app
HAVING AVG(amount) > 5000
ORDER BY avg_amount DESC;

-- Q8: Android vs iOS spending behavior
SELECT device_type,
       COUNT(*) as transactions,
       ROUND(SUM(amount), 2) as total_spent,
       ROUND(AVG(amount), 2) as avg_spent
FROM transactions
GROUP BY device_type
ORDER BY total_spent DESC;



SELECT upi_app,
       SUM(amount) as total_amount,
       RANK() OVER (ORDER BY SUM(amount) DESC) as rank_position
FROM transactions
GROUP BY upi_app;


SHOW CREATE TABLE transactions;