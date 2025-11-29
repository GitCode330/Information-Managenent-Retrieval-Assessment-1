-- 1. CREATE Procedure: sp_CreateTrail
-- Inserts a new trail and returns the new TrailID
CREATE PROCEDURE CW1.sp_CreateTrail
    @TrailName NVARCHAR(100),
    @Description NVARCHAR(500),
    @Difficulty NVARCHAR(20),
    @Length DECIMAL(5,2),
    @ElevationGain INT,
    @OwnerUserID INT
AS
BEGIN
    INSERT INTO CW1.Trail (TrailName, Description, Difficulty, Length, ElevationGain, OwnerUserID)
    VALUES (@TrailName, @Description, @Difficulty, @Length, @ElevationGain, @OwnerUserID);
    
    -- Return the newly created TrailID
    RETURN SCOPE_IDENTITY();
END;
GO

DECLARE @NewTrailID INT;
EXEC @NewTrailID = CW1.sp_CreateTrail 
    @TrailName = 'Test Valley Walk',
    @Description = 'A new test trail for procedure validation.',
    @Difficulty = 'Moderate',
    @Length = 4.20,
    @ElevationGain = 120,
    @OwnerUserID = 102;
SELECT @NewTrailID AS NewTrailID;

SELECT * FROM CW1.Trail WHERE TrailID = 4;

-- 2. READ Procedure: sp_GetTrailByID
-- Retrieves a specific trail by its ID
CREATE PROCEDURE CW1.sp_GetTrailByID
    @TrailID INT
AS
BEGIN
    SELECT * FROM CW1.Trail WHERE TrailID = @TrailID;
END;
GO

EXEC CW1.sp_GetTrailByID @TrailID = 4;

-- 3. UPDATE Procedure: sp_UpdateTrail
-- Updates the details of an existing trail
CREATE PROCEDURE CW1.sp_UpdateTrail
    @TrailID INT,
    @TrailName NVARCHAR(100),
    @Description NVARCHAR(500),
    @Difficulty NVARCHAR(20),
    @Length DECIMAL(5,2),
    @ElevationGain INT
AS
BEGIN
    UPDATE CW1.Trail
    SET TrailName = @TrailName,
        Description = @Description,
        Difficulty = @Difficulty,
        Length = @Length,
        ElevationGain = @ElevationGain
    WHERE TrailID = @TrailID;
END;
GO

EXEC CW1.sp_UpdateTrail 
    @TrailID = 4,
    @TrailName = 'Updated Valley Hike',
    @Description = 'This description has been updated via the stored procedure.',
    @Difficulty = 'Easy',
    @Length = 4.50,
    @ElevationGain = 110;

EXEC CW1.sp_GetTrailByID @TrailID = 4;

-- 4. DELETE Procedure: sp_DeleteTrail
-- Deletes a specific trail by its ID
CREATE PROCEDURE CW1.sp_DeleteTrail
    @TrailID INT
AS
BEGIN
    DELETE FROM CW1.Trail WHERE TrailID = @TrailID;
END;
GO

EXEC CW1.sp_DeleteTrail @TrailID = 4;

EXEC CW1.sp_GetTrailByID @TrailID = 4;


