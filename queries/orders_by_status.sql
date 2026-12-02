-- name: OrdersByStatus
SELECT o.id, o.total_cents, o.created_at, c.name, c.email
FROM orders o
JOIN customers c ON c.id = o.customer_id
WHERE lower(o.status) = lower($1)
ORDER BY o.created_at DESC;
