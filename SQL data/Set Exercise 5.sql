-- Create a view that combines Trail details, Owner name, and a list of Features
CREATE VIEW CW1.vw_TrailOverview AS
SELECT 
    t.TrailID,
    t.TrailName,
    t.Description,
    t.Difficulty,
    t.Length,
    t.ElevationGain,
    u.UserName AS OwnerName,
    -- Aggregate all features for this trail into a single string
    STUFF((
        SELECT ', ' + f.FeatureName
        FROM CW1.Trail_Feature tf
        INNER JOIN CW1.Feature f ON tf.FeatureID = f.FeatureID
        WHERE tf.TrailID = t.TrailID
        FOR XML PATH(''), TYPE
    ).value('.', 'NVARCHAR(MAX)'), 1, 2, '') AS Features
FROM 
    CW1.Trail t
INNER JOIN 
    CW1.[USER] u ON t.OwnerUserID = u.OwnerUserID;
GO

SELECT * FROM CW1.vw_TrailOverview;

SELECT TrailName, OwnerName, Features FROM CW1.vw_TrailOverview WHERE Difficulty = 'Hard';