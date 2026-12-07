CREATE TABLE [Payments2].[ApprenticeshipEmploymentVerificationHistory]
(
    Id BIGINT NOT NULL IDENTITY CONSTRAINT PK_ApprenticeshipEmploymentVerificationHistory PRIMARY KEY,
    ApprenticeshipId BIGINT NOT NULL,
    [PreEmploymentStatus] TINYINT NOT NULL,
    [PreEmploymentCorrelationId] UNIQUEIDENTIFIER NULL,
    [FirstHiringGrantStatus] TINYINT NOT NULL,
    [FirstHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [SecondHiringGrantStatus] TINYINT NOT NULL,
    [SecondHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [CreationDate] DATETIME2 NOT NULL,
    [UpdateDate] DATETIME2 NOT NULL
)
