
USE RetailSourceDB;
GO

IF OBJECT_ID('dbo.IngestionAudit', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.IngestionAudit
    (
        AuditID BIGINT IDENTITY(1,1) PRIMARY KEY,
        PipelineRunID VARCHAR(100) NOT NULL,
        PipelineName VARCHAR(200) NOT NULL,
        MetadataID INT NOT NULL,
        SourceType VARCHAR(30) NOT NULL,
        SourceTable VARCHAR(150) NOT NULL,
        TargetFileName VARCHAR(250) NULL,
        Status VARCHAR(30) NOT NULL,
        RowsCopied BIGINT NOT NULL DEFAULT 0,
        StartedAt DATETIME2 NOT NULL DEFAULT GETDATE(),
        EndedAt DATETIME2 NULL,
        ErrorMessage VARCHAR(MAX) NULL,
        CreatedDate DATETIME2 NOT NULL DEFAULT GETDATE()
    );
END;
GO
