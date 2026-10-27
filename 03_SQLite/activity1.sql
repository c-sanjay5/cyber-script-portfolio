 CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
     borrowed_by TEXT,
     status TEXT NOT NULL
     );

INSERT INTO equipment (item_name, borrowed_by, status) VALUES
    ('tablet', 'Daniel', 'borrowed'),
    ('laptop', 'Sofia', 'borrowed'),
    ('camera', NULL, 'available'),
    ('projector', NULL, 'available'),
    ('laptop', 'Maya', 'borrowed');