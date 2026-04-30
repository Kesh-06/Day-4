INSERT INTO transactions VALUES
(1, 'North', 1200, 'active'),
(2, 'South', 1500, 'active'),
(3, 'East', 900, 'inactive'),
(4, 'West', 2000, 'active'),
(5, 'North', 1700, 'active'),
(6, 'South', 2200, 'active'),
(7, 'East', 1100, 'inactive'),
(8, 'West', 1300, 'active'),
(9, 'North', 800, 'active'),
(10, 'South', 2100, 'active');
SELECT * FROM transactions;
SELECT user_id, region, SUM(payment_amount) as total_spent
FROM transactions
WHERE account_status = 'active'
GROUP BY user_id, region
ORDER BY total_spent DESC
LIMIT 10;