CREATE TABLE [Payments2].[ApprenticeshipEmploymentVerificationHistory]
(
    Id BIGINT NOT NULL IDENTITY CONSTRAINT PK_ApprenticeshipEmploymentVerificationHistory PRIMARY KEY,
    ApprenticeshipId BIGINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerificationHistory__Apprenticeship FOREIGN KEY REFERENCES [Payments2].[Apprenticeship] (Id),
    [PreEmploymentStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerificationHistory__PreEmploymentStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [PreEmploymentCorrelationId] UNIQUEIDENTIFIER NULL,
    [FirstHiringGrantStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerificationHistory__FirstHiringGrantStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [FirstHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [SecondHiringGrantStatus] TINYINT NOT NULL CONSTRAINT FK_ApprenticeshipEmploymentVerificationHistory__SecondHiringGrantStatus_EmploymentValidationStatus FOREIGN KEY REFERENCES [Payments2].[EmploymentValidationStatus] (Id),
    [SecondHiringGrantCorrelationId] UNIQUEIDENTIFIER NULL,
    [CreationDate] DATETIME2 NOT NULL,
    [UpdateDate] DATETIME2 NOT NULL
)
