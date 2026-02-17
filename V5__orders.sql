-- ============================
-- ORDERS TABLE
-- ============================
CREATE TABLE orders (
    order_id        BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    user_id         BIGINT NOT NULL,
    order_status    VARCHAR(30) NOT NULL,      -- PENDING, CONFIRMED, SHIPPED, DELIVERED, CANCELLED
    total_amount    DECIMAL(12, 2) NOT NULL,
    order_date      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_orders_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);

-- ============================
-- ORDER ITEMS TABLE
-- ============================
CREATE TABLE order_items (
    order_item_id   BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id        BIGINT NOT NULL,
    item_id         BIGINT NOT NULL,
    quantity        INT NOT NULL CHECK (quantity > 0),
    price_per_unit  DECIMAL(10, 2) NOT NULL,

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_order_items_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);

-- ============================
-- INDEXES FOR PERFORMANCE
-- ============================
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
