-- ======================================================
-- V4__item_details_and_composition.sql
-- Purpose:
--   Store detailed food metadata such as:
--   - food type
--   - ingredients
--   - preparation steps
--   - composition percentages
-- ======================================================

/* =====================================================
   ITEM DETAILS
   ===================================================== */

CREATE TABLE item_details (
    id BINARY(16) PRIMARY KEY,
    item_id BINARY(16) NOT NULL UNIQUE,

    food_type VARCHAR(20) NOT NULL,

    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_item_details_item
        FOREIGN KEY (item_id)
        REFERENCES items(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    INDEX idx_item_details_food_type (food_type)
);

/* =====================================================
   ITEM INGREDIENTS
   ===================================================== */

CREATE TABLE item_ingredients (
    item_details_id BINARY(16) NOT NULL,
    ingredient VARCHAR(100) NOT NULL,

    PRIMARY KEY (item_details_id, ingredient),

    CONSTRAINT fk_item_ingredients_item_details
        FOREIGN KEY (item_details_id)
        REFERENCES item_details(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

/* =====================================================
   ITEM PREPARATION STEPS
   ===================================================== */

CREATE TABLE item_preparation_steps (
    item_details_id BINARY(16) NOT NULL,
    step_order INT NOT NULL,

    instruction VARCHAR(500) NOT NULL,
    minutes INT NOT NULL DEFAULT 0,
    temperature VARCHAR(50),

    PRIMARY KEY (item_details_id, step_order),

    CONSTRAINT fk_item_prep_steps_item_details
        FOREIGN KEY (item_details_id)
        REFERENCES item_details(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

/* =====================================================
   ITEM COMPOSITION
   ===================================================== */

CREATE TABLE item_composition (
    item_details_id BINARY(16) NOT NULL,
    ingredient_name VARCHAR(100) NOT NULL,
    percentage DECIMAL(5,2) NOT NULL CHECK (percentage > 0 AND percentage <= 100),

    PRIMARY KEY (item_details_id, ingredient_name),

    CONSTRAINT fk_item_composition_item_details
        FOREIGN KEY (item_details_id)
        REFERENCES item_details(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

/* =====================================================
   TRIGGERS
   ===================================================== */

DELIMITER //

-- Auto-generate UUID for item_details
CREATE TRIGGER trg_item_details_before_insert
BEFORE INSERT ON item_details
FOR EACH ROW
BEGIN
    IF NEW.id IS NULL THEN
        SET NEW.id = UUID_TO_BIN(UUID(), 1);
    END IF;
END //

-- Normalize food_type to Pascal Case
CREATE TRIGGER trg_item_details_food_type_bi
BEFORE INSERT ON item_details
FOR EACH ROW
BEGIN
    SET NEW.food_type = to_pascal_case(NEW.food_type);
END //

CREATE TRIGGER trg_item_details_food_type_bu
BEFORE UPDATE ON item_details
FOR EACH ROW
BEGIN
    SET NEW.food_type = to_pascal_case(NEW.food_type);
END //

-- Normalize ingredient names
CREATE TRIGGER trg_item_ingredients_bi
BEFORE INSERT ON item_ingredients
FOR EACH ROW
BEGIN
    SET NEW.ingredient = to_pascal_case(NEW.ingredient);
END //

CREATE TRIGGER trg_item_ingredients_bu
BEFORE UPDATE ON item_ingredients
FOR EACH ROW
BEGIN
    SET NEW.ingredient = to_pascal_case(NEW.ingredient);
END //

CREATE TRIGGER trg_item_composition_bi
BEFORE INSERT ON item_composition
FOR EACH ROW
BEGIN
    SET NEW.ingredient_name = to_pascal_case(NEW.ingredient_name);
END //

CREATE TRIGGER trg_item_composition_bu
BEFORE UPDATE ON item_composition
FOR EACH ROW
BEGIN
    SET NEW.ingredient_name = to_pascal_case(NEW.ingredient_name);
END //

DELIMITER ;
