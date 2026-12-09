CREATE TABLE [Payments2].[ApprenticeshipEmploymentVerification]
(
    Id BIGINT NOT NULL IDENTITY CONSTRAINT PK_ApprenticeshipEmploymentVerification PRIMARY KEY,
    ApprenticeshipId BIGINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerification__Apprenticeship FOREIGN KEY REFERENCES [Payments2].[Apprenticeship] (Id),
    [PreEmploymentStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerification__PreEmploymentStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [PreEmploymentCorrelationId] UNIQUEIDENTIFIER NULL,
    [FirstHiringGrantStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerification__FirstHiringGrantStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [FirstHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [SecondHiringGrantStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerification__SecondHiringGrantStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [SecondHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [CreationDate] DATETIME2 NOT NULL CONSTRAINT DF_ApprenticeshipEmploymentVerification__CreationDate DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT UQ_ApprenticeshipEmploymentVerification_ApprenticeshipId UNIQUE (ApprenticeshipId)
)