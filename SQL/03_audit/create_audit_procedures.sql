
USE RetailSourceDB;
GO

-- 1. Start ingestion audit
CREATE OR ALTER PROCEDURE dbo.usp_StartIngestionAudit
(
    @PipelineRunID VARCHAR(100),
    @PipelineName VARCHAR(200),
    @MetadataID INT,
    @SourceType VARCHAR(30),
    @SourceTable VARCHAR(150),
    @TargetFileName VARCHAR(250)
)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.IngestionAudit
    (
        PipelineRunID,
        PipelineName,
        MetadataID,
        SourceType,
        SourceTable,
        TargetFileName,
        Status
    )
    VALUES
    (
        @PipelineRunID,
        @PipelineName,
        @MetadataID,
        @SourceType,
        @SourceTable,
        @TargetFileName,
        'RUNNING'
    );

    SELECT CAST(SCOPE_IDENTITY() AS BIGINT) AS AuditID;
END;
GO

-- 2. End ingestion audit
CREATE OR ALTER PROCEDURE dbo.usp_EndIngestionAudit
(
    @AuditID BIGINT,
    @Status VARCHAR(30),
    @RowsCopied BIGINT = 0,
    @ErrorMessage VARCHAR(MAX) = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.IngestionAudit
    SET
        Status = @Status,
        RowsCopied = @RowsCopied,
        EndedAt = GETDATE(),
        ErrorMessage = @ErrorMessage
    WHERE AuditID = @AuditID;
END;
GO
