-- Measure retrieval recall
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.documents (id TEXT PRIMARY KEY, relevant BIGINT, found BIGINT);

INSERT INTO unishop.documents VALUES ('A', 1, 1), ('B', 1, 0), ('C', 0, 1), ('D', 1, 1);

SELECT id
FROM unishop.documents
WHERE relevant = 1
AND found = 0;

SELECT SUM(relevant) AS needed, SUM(relevant * found) AS recovered
FROM unishop.documents;
