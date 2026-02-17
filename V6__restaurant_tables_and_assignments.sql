-- =====================================================
-- 1. RESTAURANT TABLES (BASIC VERSION)
-- =====================================================
CREATE TABLE restaurant_tables (
    table_id        BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    table_number    INT NOT NULL,
    capacity        INT NOT NULL CHECK (capacity > 0),
    is_active       BOOLEAN DEFAULT TRUE,

    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_restaurant_table_number UNIQUE (table_number)
);

-- =====================================================
-- 2. RESTAURANT TABLES V2 (ENHANCED VERSION)
-- =====================================================
CREATE TABLE restaurant_tables_v2 (
    table_id        BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    table_code      VARCHAR(20) NOT NULL,            -- T1, A12, VIP-3
    capacity        INT NOT NULL CHECK (capacity > 0),
    location        VARCHAR(50),                     -- Indoor, Outdoor, Rooftop
    table_status    VARCHAR(30) NOT NULL,            -- AVAILABLE, OCCUPIED, RESERVED, MAINTENANCE
    is_active       BOOLEAN DEFAULT TRUE,

    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_restaurant_table_code UNIQUE (table_code)
);

-- =====================================================
-- 3. TABLE ASSIGNMENTS HISTORY
-- =====================================================
CREATE TABLE table_assignments_history (
    assignment_id       BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    table_id            BIGINT NOT NULL,
    order_id            BIGINT NOT NULL,
    assigned_at         TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    released_at         TIMESTAMP,
    assignment_status   VARCHAR(30) NOT NULL,    -- ASSIGNED, RELEASED, CANCELLED

    CONSTRAINT fk_assignment_table
        FOREIGN KEY (table_id)
        REFERENCES restaurant_tables_v2(table_id),

    CONSTRAINT fk_assignment_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- =====================================================
-- INDEXES FOR PERFORMANCE
-- =====================================================
CREATE INDEX idx_table_assignments_table_id
    ON table_assignments_history(table_id);

CREATE INDEX idx_table_assignments_order_id
    ON table_assignments_history(order_id);

CREATE INDEX idx_restaurant_tables_v2_status
    ON restaurant_tables_v2(table_status);
