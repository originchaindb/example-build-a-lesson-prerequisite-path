-- Build a lesson prerequisite path
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.prereqs (id TEXT PRIMARY KEY, parent TEXT);

INSERT INTO unishop.prereqs VALUES ('Solo', 'Chords'), ('Chords', 'Notes'), ('Notes', NULL), ('Duet', 'Chords');

SELECT id, parent
FROM unishop.prereqs
WHERE id = 'Solo';

SELECT a.parent, b.parent
FROM unishop.prereqs a
JOIN unishop.prereqs b ON a.parent = b.id
WHERE a.id = 'Solo';
