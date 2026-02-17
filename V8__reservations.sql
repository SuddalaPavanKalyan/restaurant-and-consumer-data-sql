-- =====================================================
-- RESERVATIONS
-- =====================================================
CREATE TABLE reservations (
    reservation_id     BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    user_id            BIGINT NOT NULL,
    table_id           BIGINT,
    reservation_time   TIMESTAMP NOT NULL,
    number_of_guests   INT NOT NULL CHECK (number_of_guests > 0),
    status             VARCHAR(30) NOT NULL,  -- BOOKED, SEATED, CANCELLED, NO_SHOW, COMPLETED
    special_request    VARCHAR(255),

    created_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reservations_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_reservations_table
        FOREIGN KEY (table_id)
        REFERENCES restaurant_tables_v2(table_id)
);

-- =====================================================
-- INDEXES
-- =====================================================
CREATE INDEX idx_reservations_time
    ON reservations(reservation_time);

CREATE INDEX idx_reservations_status
    ON reservations(status);
