-- Speed up the "orders by status" admin page.
CREATE INDEX orders_status_idx ON orders (status);
