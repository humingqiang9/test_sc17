-- SQL查询：连接用户表和订单表
-- 假设用户表为 users，订单表为 orders
-- 通过 user_id 字段进行连接

SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    o.id AS order_id,
    o.order_date,
    o.amount,
    o.status
FROM users u
INNER JOIN orders o ON u.id = o.user_id
ORDER BY o.order_date DESC;
