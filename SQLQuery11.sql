CREATE TABLE TempTable AS
SELECT DISTINCT *
FROM OriginalTable;
DELETE FROM OriginalTable;
INSERT INTO OriginalTable
SELECT *
FROM TempTable;
DROP TABLE TempTable;
