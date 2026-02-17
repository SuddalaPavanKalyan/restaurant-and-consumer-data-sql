-- =====================================================
-- REVIEWS
-- =====================================================
CREATE TABLE reviews (
    review_id       BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    user_id         BIGINT NOT NULL,
    order_id        BIGINT,
    rating          INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment         VARCHAR(500),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_reviews_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- =====================================================
-- AUDIT LOGS
-- =====================================================
CREATE TABLE audit_logs (
    audit_id        BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    entity_name     VARCHAR(50) NOT NULL,     -- ORDER, PAYMENT, RESERVATION, TABLE
    entity_id       BIGINT NOT NULL,
    action          VARCHAR(30) NOT NULL,     -- CREATE, UPDATE, DELETE, STATUS_CHANGE
    performed_by    BIGINT,
    old_value       TEXT,
    new_value       TEXT,
    performed_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_user
        FOREIGN KEY (performed_by)
        REFERENCES users(user_id)
);

-- =====================================================
-- INDEXES
-- =====================================================
CREATE INDEX idx_reviews_rating
    ON reviews(rating);

CREATE INDEX idx_audit_entity
    ON audit_logs(entity_name, entity_id);
