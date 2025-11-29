-- 1. Create a separate log table to store trail addition audits
CREATE TABLE CW1.TrailAuditLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    TrailID INT NOT NULL,
    TrailName NVARCHAR(100) NOT NULL,
    AddedByUserID INT NOT NULL,
    DateAdded DATETIME2 NOT NULL DEFAULT GETUTCDATE()
);
GO

-- 2. Create the trigger to fire after an INSERT on the Trail table
CREATE TRIGGER CW1.trg_LogTrailAddition
ON CW1.Trail
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON; -- Suppress the "rows affected" message

    -- Insert the audit record using data from the virtual 'inserted' table
    INSERT INTO CW1.TrailAuditLog (TrailID, TrailName, AddedByUserID)
    SELECT 
        i.TrailID,
        i.TrailName,
        i.OwnerUserID
    FROM 
        inserted i;
END;
GO

-- Shows the log table is empty before insert a new trail
SELECT * FROM CW1.TrailAuditLog;

INSERT INTO CW1.Trail (TrailName, Description, Difficulty, Length, ElevationGain, OwnerUserID)
VALUES ('Coastal Path Adventure', 'A beautiful walk along the cliffs with stunning sea views.', 'Moderate', 7.20, 200, 103);

-- Shows the result of the TrailAuditLog table after the Insertion
SELECT * FROM CW1.TrailAuditLog;
