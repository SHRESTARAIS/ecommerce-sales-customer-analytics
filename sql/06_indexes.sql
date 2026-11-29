USE olist_ecommerce;

CREATE INDEX idx_customers_id
ON customers(customer_id(32));

CREATE INDEX idx_customers_unique_id
ON customers(customer_unique_id(32));

CREATE INDEX idx_orders_id
ON orders(order_id(32));

CREATE INDEX idx_orders_customer
ON orders(customer_id(32));

CREATE INDEX idx_orders_status
ON orders(order_status(20));

CREATE INDEX idx_items_order
ON order_items(order_id(32));

CREATE INDEX idx_items_product
ON order_items(product_id(32));

CREATE INDEX idx_items_seller
ON order_items(seller_id(32));

CREATE INDEX idx_payments_order
ON order_payments(order_id(32));

CREATE INDEX idx_reviews_order
ON order_reviews(order_id(32));

CREATE INDEX idx_products_id
ON products(product_id(32));

CREATE INDEX idx_products_category
ON products(product_category_name(100));

CREATE INDEX idx_sellers_id
ON sellers(seller_id(32));

CREATE INDEX idx_category_name
ON category_translation(product_category_name(100));