-- =====================================================
-- KITCHEN ORDERS (KOT)
-- =====================================================
CREATE TABLE kitchen_orders (
    kitchen_order_id     BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id             BIGINT NOT NULL,
    table_id             BIGINT,
    status               VARCHAR(30) NOT NULL,   -- PENDING, PREPARING, READY, SERVED
    priority             VARCHAR(20),            -- NORMAL, HIGH
    created_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_kitchen_orders_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_kitchen_orders_table
        FOREIGN KEY (table_id)
        REFERENCES restaurant_tables_v2(table_id)
);

-- =====================================================
-- KITCHEN ORDER ITEMS
-- =====================================================
CREATE TABLE kitchen_order_items (
    kitchen_order_item_id    BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    kitchen_order_id         BIGINT NOT NULL,
    item_id                  BIGINT NOT NULL,
    quantity                 INT NOT NULL CHECK (quantity > 0),
    preparation_status       VARCHAR(30) NOT NULL, -- QUEUED, COOKING, DONE
    notes                    VARCHAR(255),

    CONSTRAINT fk_kitchen_items_kitchen_order
        FOREIGN KEY (kitchen_order_id)
        REFERENCES kitchen_orders(kitchen_order_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_kitchen_items_item
        FOREIGN KEY (item_id)
        REFERENCES items(item_id)
);

-- =====================================================
-- INDEXES
-- =====================================================
CREATE INDEX idx_kitchen_orders_status
    ON kitchen_orders(status);

CREATE INDEX idx_kitchen_items_status
    ON kitchen_order_items(preparation_status);
