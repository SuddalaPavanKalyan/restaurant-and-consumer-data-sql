
-- ============================
-- PAYMENTS TABLE
-- ============================
CREATE TABLE payments (
    payment_id      BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    order_id        BIGINT NOT NULL,
    payment_method  VARCHAR(30) NOT NULL,       -- CARD, UPI, NET_BANKING, COD
    payment_status  VARCHAR(30) NOT NULL,       -- INITIATED, SUCCESS, FAILED, REFUNDED
    transaction_id  VARCHAR(100) UNIQUE,
    amount_paid     DECIMAL(12, 2) NOT NULL,
    payment_date    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON DELETE CASCADE
);

CREATE INDEX idx_payments_order_id ON payments(order_id);
