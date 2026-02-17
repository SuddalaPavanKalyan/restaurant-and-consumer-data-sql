-- charset & collation assumed handled by infra or initial bootstrap
-- utility functions
DELIMITER //

CREATE FUNCTION to_pascal_case(input_str TEXT) RETURNS TEXT
DETERMINISTIC
BEGIN
    DECLARE result TEXT DEFAULT '';
    DECLARE word TEXT;
    DECLARE space_pos INT DEFAULT 0;

    SET input_str = REPLACE(input_str, '_', ' ');

    WHILE LENGTH(input_str) > 0 DO
        SET space_pos = LOCATE(' ', input_str);
        IF space_pos = 0 THEN
            SET word = input_str;
            SET input_str = '';
        ELSE
            SET word = LEFT(input_str, space_pos - 1);
            SET input_str = SUBSTRING(input_str, space_pos + 1);
        END IF;

        SET result = CONCAT_WS(' ',
            result,
            CONCAT(UPPER(LEFT(word,1)), LOWER(SUBSTRING(word,2)))
        );
    END WHILE;

    RETURN TRIM(result);
END //

DELIMITER ;
