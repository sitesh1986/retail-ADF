
USE RetailSourceDB;
GO

-- Check metadata configuration
SELECT
    MetadataID,
    SourceSchema,
    SourceTable,
    LoadType,
    WatermarkColumn,
    IsActive,
    TargetFolder,
    FileName,
    SourceType,
    SourceURL,
    FileFormat,
    BaseURL,
    RelativeURL
FROM dbo.IngestionMetadata
ORDER BY MetadataID;

-- Check active source counts
SELECT
    SourceType,
    COUNT(*) AS TotalSources
FROM dbo.IngestionMetadata
WHERE IsActive = 1
GROUP BY SourceType;
