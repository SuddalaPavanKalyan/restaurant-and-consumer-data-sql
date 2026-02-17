-- this table is used for staff attendance

CREATE TABLE staff_attendance (
    id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID(), 1)),
    staff_id BINARY(16) NOT NULL,
    check_action ENUM('CHECK_IN','CHECK_OUT') NOT NULL,
    checked_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_attendance_staff FOREIGN KEY (staff_id)
        REFERENCES users(id)
);
