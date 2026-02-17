CREATE TABLE categories (
    id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID(), 1)),
    name VARCHAR(50) NOT NULL,
    UNIQUE KEY uk_category_name (name)
);

CREATE TABLE items (
    id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID(), 1)),
    name VARCHAR(50) NOT NULL,
    category_id BINARY(16) NOT NULL,
    CONSTRAINT fk_item_category FOREIGN KEY (category_id)
        REFERENCES categories(id)
);

CREATE TABLE varieties (
    id BINARY(16) PRIMARY KEY DEFAULT (UUID_TO_BIN(UUID(), 1)),
    name VARCHAR(50) NOT NULL,
    item_id BINARY(16) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    UNIQUE KEY uk_variety_name_item (name, item_id),
    CONSTRAINT fk_variety_item FOREIGN KEY (item_id)
        REFERENCES items(id)
);
