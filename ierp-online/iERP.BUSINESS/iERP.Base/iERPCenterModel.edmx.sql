
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 08/24/2021 13:08:43
-- Generated from EDMX file: D:\sources\Repos\DoAn2021\iso-online\iERP.BUSINESS\iERP.Base\iERPCenterModel.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [iERP_CENTER];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[FK_CenterAuditAnswers_CenterAuditQuestions]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterAuditAnswers] DROP CONSTRAINT [FK_CenterAuditAnswers_CenterAuditQuestions];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterAuditCategoryQuestions_ISONaceCodes]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterAuditCategoryQuestions] DROP CONSTRAINT [FK_CenterAuditCategoryQuestions_ISONaceCodes];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterAuditQuestions_CenterAuditCategoryQuestions]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterAuditQuestions] DROP CONSTRAINT [FK_CenterAuditQuestions_CenterAuditCategoryQuestions];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterDepartmentRequirments_CenterDepartmentRequirmentCategories]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterDepartmentRequirments] DROP CONSTRAINT [FK_CenterDepartmentRequirments_CenterDepartmentRequirmentCategories];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterDepartmentRequirments_ISOStandards]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterDepartmentRequirments] DROP CONSTRAINT [FK_CenterDepartmentRequirments_ISOStandards];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterKPICriteriaCategories_ISONaceCodes]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterKPICriteriaCategories] DROP CONSTRAINT [FK_CenterKPICriteriaCategories_ISONaceCodes];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterKPICriteriaPoints_CenterKPICriterias]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterKPICriteriaPoints] DROP CONSTRAINT [FK_CenterKPICriteriaPoints_CenterKPICriterias];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterKPICriterias_CenterKPICriteriaCategories]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterKPICriterias] DROP CONSTRAINT [FK_CenterKPICriterias_CenterKPICriteriaCategories];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterRiskTreatments_CenterRiskMethods]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterRiskTreatments] DROP CONSTRAINT [FK_CenterRiskTreatments_CenterRiskMethods];
GO
IF OBJECT_ID(N'[dbo].[FK_CenterRiskTreatments_CenterRisks]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterRiskTreatments] DROP CONSTRAINT [FK_CenterRiskTreatments_CenterRisks];
GO
IF OBJECT_ID(N'[dbo].[FK_CustomerSystemModules_CenterModules1]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CustomerSystemModules] DROP CONSTRAINT [FK_CustomerSystemModules_CenterModules1];
GO
IF OBJECT_ID(N'[dbo].[FK_CustomerSystemModules_CustomerSystems1]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CustomerSystemModules] DROP CONSTRAINT [FK_CustomerSystemModules_CustomerSystems1];
GO
IF OBJECT_ID(N'[dbo].[FK_CustomerSystems_CenterSystems]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CustomerSystems] DROP CONSTRAINT [FK_CustomerSystems_CenterSystems];
GO
IF OBJECT_ID(N'[dbo].[FK_CustomerSystems_Files]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CustomerSystems] DROP CONSTRAINT [FK_CustomerSystems_Files];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_ISOMeetings_dbo_ISOes_ISOID]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOMeetings] DROP CONSTRAINT [FK_dbo_ISOMeetings_dbo_ISOes_ISOID];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_ISOModules_dbo_CenterModules_CenterModuleID]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOStandardModules] DROP CONSTRAINT [FK_dbo_ISOModules_dbo_CenterModules_CenterModuleID];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_ISOModules_dbo_ISOes_ISOID]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOStandardModules] DROP CONSTRAINT [FK_dbo_ISOModules_dbo_ISOes_ISOID];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_ISOStandards_dbo_ISOes_ISOID]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexes] DROP CONSTRAINT [FK_dbo_ISOStandards_dbo_ISOes_ISOID];
GO
IF OBJECT_ID(N'[dbo].[FK_DepartmentRequirmentAttachments_DepartmentRequirments]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterDepartmentRequirmentAttachments] DROP CONSTRAINT [FK_DepartmentRequirmentAttachments_DepartmentRequirments];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOClauseCriterias_ISOClauses]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexCriterias] DROP CONSTRAINT [FK_ISOClauseCriterias_ISOClauses];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOClauseModules_CenterModules]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexModules] DROP CONSTRAINT [FK_ISOClauseModules_CenterModules];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOClauseModules_ISOClauses]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexModules] DROP CONSTRAINT [FK_ISOClauseModules_ISOClauses];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOIndexFunctions_CenterFunctions]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexFunctions] DROP CONSTRAINT [FK_ISOIndexFunctions_CenterFunctions];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOIndexFunctions_ISOIndexes]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOIndexFunctions] DROP CONSTRAINT [FK_ISOIndexFunctions_ISOIndexes];
GO
IF OBJECT_ID(N'[dbo].[FK_ISOStandardLibraries_ISOStandards]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOStandardLibraries] DROP CONSTRAINT [FK_ISOStandardLibraries_ISOStandards];
GO
IF OBJECT_ID(N'[dbo].[FK_Risk_RiskCategories]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterRisks] DROP CONSTRAINT [FK_Risk_RiskCategories];
GO
IF OBJECT_ID(N'[dbo].[FK_RiskCategories_ISOStandards]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[CenterRiskCategories] DROP CONSTRAINT [FK_RiskCategories_ISOStandards];
GO
IF OBJECT_ID(N'[dbo].[FK_RiskTempControls_ISOStandards]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ISOControls] DROP CONSTRAINT [FK_RiskTempControls_ISOStandards];
GO
IF OBJECT_ID(N'[dbo].[FK_Tutorials_AttachmentFiles]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Tutorials] DROP CONSTRAINT [FK_Tutorials_AttachmentFiles];
GO

-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[CenterActions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterActions];
GO
IF OBJECT_ID(N'[dbo].[CenterAuditAnswers]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterAuditAnswers];
GO
IF OBJECT_ID(N'[dbo].[CenterAuditCategoryQuestions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterAuditCategoryQuestions];
GO
IF OBJECT_ID(N'[dbo].[CenterAuditQuestions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterAuditQuestions];
GO
IF OBJECT_ID(N'[dbo].[CenterDepartmentRequirmentAttachments]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterDepartmentRequirmentAttachments];
GO
IF OBJECT_ID(N'[dbo].[CenterDepartmentRequirmentCategories]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterDepartmentRequirmentCategories];
GO
IF OBJECT_ID(N'[dbo].[CenterDepartmentRequirments]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterDepartmentRequirments];
GO
IF OBJECT_ID(N'[dbo].[CenterFunctions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterFunctions];
GO
IF OBJECT_ID(N'[dbo].[CenterKPICriteriaCategories]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterKPICriteriaCategories];
GO
IF OBJECT_ID(N'[dbo].[CenterKPICriteriaPoints]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterKPICriteriaPoints];
GO
IF OBJECT_ID(N'[dbo].[CenterKPICriterias]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterKPICriterias];
GO
IF OBJECT_ID(N'[dbo].[CenterModules]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterModules];
GO
IF OBJECT_ID(N'[dbo].[CenterRiskCategories]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterRiskCategories];
GO
IF OBJECT_ID(N'[dbo].[CenterRiskMethods]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterRiskMethods];
GO
IF OBJECT_ID(N'[dbo].[CenterRisks]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterRisks];
GO
IF OBJECT_ID(N'[dbo].[CenterRiskTreatments]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterRiskTreatments];
GO
IF OBJECT_ID(N'[dbo].[CenterSystems]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CenterSystems];
GO
IF OBJECT_ID(N'[dbo].[CustomerSystemModules]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CustomerSystemModules];
GO
IF OBJECT_ID(N'[dbo].[CustomerSystems]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CustomerSystems];
GO
IF OBJECT_ID(N'[dbo].[Files]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Files];
GO
IF OBJECT_ID(N'[dbo].[ISOControls]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOControls];
GO
IF OBJECT_ID(N'[dbo].[ISOIndexCriterias]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOIndexCriterias];
GO
IF OBJECT_ID(N'[dbo].[ISOIndexes]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOIndexes];
GO
IF OBJECT_ID(N'[dbo].[ISOIndexFunctions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOIndexFunctions];
GO
IF OBJECT_ID(N'[dbo].[ISOIndexModules]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOIndexModules];
GO
IF OBJECT_ID(N'[dbo].[ISOMeetings]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOMeetings];
GO
IF OBJECT_ID(N'[dbo].[ISONaceCodes]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISONaceCodes];
GO
IF OBJECT_ID(N'[dbo].[ISOStandardLibraries]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOStandardLibraries];
GO
IF OBJECT_ID(N'[dbo].[ISOStandardModules]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOStandardModules];
GO
IF OBJECT_ID(N'[dbo].[ISOStandards]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ISOStandards];
GO
IF OBJECT_ID(N'[dbo].[Tutorials]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Tutorials];
GO

-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'CenterActions'
CREATE TABLE [dbo].[CenterActions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [SystemCode] nvarchar(max)  NULL,
    [Code] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [ModuleCode] nvarchar(max)  NULL,
    [FunctionCode] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterFunctions'
CREATE TABLE [dbo].[CenterFunctions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [SystemCode] nvarchar(max)  NULL,
    [Code] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [ModuleCode] nvarchar(max)  NULL,
    [ParentCode] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsShow] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [IsGroup] bit  NOT NULL,
    [Position] int  NOT NULL,
    [Url] nvarchar(max)  NULL,
    [Icon] nvarchar(max)  NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterModules'
CREATE TABLE [dbo].[CenterModules] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [SystemCode] nvarchar(max)  NULL,
    [Code] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsShow] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Position] int  NOT NULL,
    [Icon] nvarchar(max)  NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterRiskCategories'
CREATE TABLE [dbo].[CenterRiskCategories] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [Name] nvarchar(max)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterRiskMethods'
CREATE TABLE [dbo].[CenterRiskMethods] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Level] nvarchar(max)  NULL,
    [Color] nvarchar(max)  NULL,
    [Method] nvarchar(max)  NULL,
    [Description] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterRisks'
CREATE TABLE [dbo].[CenterRisks] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterRiskCategoryID] int  NOT NULL,
    [Name] nvarchar(max)  NOT NULL,
    [Weakness] nvarchar(max)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterRiskTreatments'
CREATE TABLE [dbo].[CenterRiskTreatments] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterRiskID] int  NOT NULL,
    [CenterRiskMethodID] int  NOT NULL,
    [Action] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterSystems'
CREATE TABLE [dbo].[CenterSystems] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [SystemCode] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [Url] nvarchar(max)  NULL,
    [DBSource] nvarchar(max)  NULL,
    [DBUserID] nvarchar(max)  NULL,
    [DBPassword] nvarchar(max)  NULL,
    [MailHost] nvarchar(max)  NULL,
    [MailPort] int  NULL,
    [MailEnableSsl] bit  NULL,
    [MailUserName] nvarchar(max)  NULL,
    [MailUserPassword] nvarchar(max)  NULL,
    [ImageUser] varbinary(max)  NULL,
    [ImageLogo] varbinary(max)  NULL,
    [Description] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [DocumentFolder] nvarchar(500)  NULL
);
GO

-- Creating table 'CustomerSystemModules'
CREATE TABLE [dbo].[CustomerSystemModules] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CustomerSystemID] int  NOT NULL,
    [CenterModuleID] int  NOT NULL,
    [IsNew] bit  NOT NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CustomerSystems'
CREATE TABLE [dbo].[CustomerSystems] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CustomerID] int  NOT NULL,
    [CenterSystemID] int  NOT NULL,
    [Code] nvarchar(max)  NULL,
    [Company] nvarchar(max)  NULL,
    [FileID] uniqueidentifier  NULL,
    [DataSize] int  NULL,
    [IsNew] bit  NOT NULL,
    [IsUpgradeData] bit  NOT NULL,
    [IsUpgradeModule] bit  NOT NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [DBName] nvarchar(max)  NULL,
    [DBSource] nvarchar(max)  NULL,
    [DBUserID] nvarchar(max)  NULL,
    [DBPassword] nvarchar(max)  NULL,
    [CompleteAt] datetime  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'Files'
CREATE TABLE [dbo].[Files] (
    [ID] uniqueidentifier  NOT NULL,
    [Name] nvarchar(max)  NULL,
    [Extension] nvarchar(max)  NULL,
    [Size] float  NOT NULL,
    [Type] nvarchar(max)  NULL,
    [Data] varbinary(max)  NULL,
    [IsDeleted] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISOControls'
CREATE TABLE [dbo].[ISOControls] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [Clause] nvarchar(max)  NOT NULL,
    [Target] nvarchar(max)  NOT NULL,
    [Control] nvarchar(max)  NULL,
    [Description] nvarchar(max)  NULL,
    [IsDelete] bit  NOT NULL,
    [IsActive] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'ISOIndexCriterias'
CREATE TABLE [dbo].[ISOIndexCriterias] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOIndexID] int  NOT NULL,
    [Name] nvarchar(200)  NOT NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Content] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISOIndexes'
CREATE TABLE [dbo].[ISOIndexes] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [Clause] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Note] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [ParentID] int  NOT NULL,
    [IsUpdateCriteria] bit  NOT NULL
);
GO

-- Creating table 'ISOIndexModules'
CREATE TABLE [dbo].[ISOIndexModules] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOIndexID] int  NOT NULL,
    [CenterModuleID] int  NOT NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'ISOMeetings'
CREATE TABLE [dbo].[ISOMeetings] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Name] nvarchar(max)  NULL,
    [Note] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISOStandardLibraries'
CREATE TABLE [dbo].[ISOStandardLibraries] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [WebLibraryCategoryID] int  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISOStandardModules'
CREATE TABLE [dbo].[ISOStandardModules] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [CenterModuleID] int  NULL,
    [IsActive] bit  NOT NULL,
    [IsShow] bit  NOT NULL,
    [IsRequired] bit  NOT NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISOStandards'
CREATE TABLE [dbo].[ISOStandards] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [IsAnnex] bit  NOT NULL,
    [IsActive] bit  NOT NULL,
    [UrlAvatar] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'Tutorials'
CREATE TABLE [dbo].[Tutorials] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [SystemCode] nvarchar(max)  NULL,
    [ModuleCode] nvarchar(max)  NULL,
    [FunctionCode] nvarchar(max)  NULL,
    [FileID] uniqueidentifier  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'CenterDepartmentRequirmentAttachments'
CREATE TABLE [dbo].[CenterDepartmentRequirmentAttachments] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [FileID] uniqueidentifier  NOT NULL,
    [CenterDepartmentRequirmentID] int  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterDepartmentRequirmentCategories'
CREATE TABLE [dbo].[CenterDepartmentRequirmentCategories] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Name] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterDepartmentRequirments'
CREATE TABLE [dbo].[CenterDepartmentRequirments] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterDepartmentRequirmentCategoryID] int  NOT NULL,
    [Name] nvarchar(max)  NOT NULL,
    [IsInner] bit  NOT NULL,
    [ISOStandardID] int  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [IsUse] bit  NOT NULL,
    [Content] nvarchar(max)  NULL,
    [Scope] nvarchar(max)  NULL,
    [Object] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterAuditAnswers'
CREATE TABLE [dbo].[CenterAuditAnswers] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterAuditQuestionID] int  NULL,
    [Answer] nvarchar(max)  NULL,
    [IsTrue] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterAuditCategoryQuestions'
CREATE TABLE [dbo].[CenterAuditCategoryQuestions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISONaceCodeID] int  NOT NULL,
    [Name] nvarchar(max)  NULL,
    [Note] nvarchar(max)  NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [ParentID] int  NOT NULL
);
GO

-- Creating table 'CenterAuditQuestions'
CREATE TABLE [dbo].[CenterAuditQuestions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterAuditCategoryQuestionID] int  NULL,
    [Name] nvarchar(max)  NULL,
    [Note] nvarchar(max)  NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterKPICriteriaCategories'
CREATE TABLE [dbo].[CenterKPICriteriaCategories] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISONaceCodeID] int  NOT NULL,
    [Name] nvarchar(max)  NOT NULL,
    [Note] nvarchar(max)  NULL,
    [IsUse] bit  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterKPICriteriaPoints'
CREATE TABLE [dbo].[CenterKPICriteriaPoints] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterKPICriteriaID] int  NOT NULL,
    [Name] nvarchar(max)  NOT NULL,
    [Note] nvarchar(max)  NOT NULL,
    [Point] decimal(18,0)  NOT NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'CenterKPICriterias'
CREATE TABLE [dbo].[CenterKPICriterias] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [CenterKPICriteriaCategoryID] int  NOT NULL,
    [Name] nvarchar(max)  NULL,
    [Note] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [Factory] int  NOT NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'ISONaceCodes'
CREATE TABLE [dbo].[ISONaceCodes] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(max)  NULL,
    [Name] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'ISOIndexFunctions'
CREATE TABLE [dbo].[ISOIndexFunctions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ISOIndexID] int  NOT NULL,
    [CenterFunctionID] int  NOT NULL,
    [IsUse] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [ID] in table 'CenterActions'
ALTER TABLE [dbo].[CenterActions]
ADD CONSTRAINT [PK_CenterActions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterFunctions'
ALTER TABLE [dbo].[CenterFunctions]
ADD CONSTRAINT [PK_CenterFunctions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterModules'
ALTER TABLE [dbo].[CenterModules]
ADD CONSTRAINT [PK_CenterModules]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterRiskCategories'
ALTER TABLE [dbo].[CenterRiskCategories]
ADD CONSTRAINT [PK_CenterRiskCategories]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterRiskMethods'
ALTER TABLE [dbo].[CenterRiskMethods]
ADD CONSTRAINT [PK_CenterRiskMethods]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterRisks'
ALTER TABLE [dbo].[CenterRisks]
ADD CONSTRAINT [PK_CenterRisks]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterRiskTreatments'
ALTER TABLE [dbo].[CenterRiskTreatments]
ADD CONSTRAINT [PK_CenterRiskTreatments]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterSystems'
ALTER TABLE [dbo].[CenterSystems]
ADD CONSTRAINT [PK_CenterSystems]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CustomerSystemModules'
ALTER TABLE [dbo].[CustomerSystemModules]
ADD CONSTRAINT [PK_CustomerSystemModules]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CustomerSystems'
ALTER TABLE [dbo].[CustomerSystems]
ADD CONSTRAINT [PK_CustomerSystems]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'Files'
ALTER TABLE [dbo].[Files]
ADD CONSTRAINT [PK_Files]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOControls'
ALTER TABLE [dbo].[ISOControls]
ADD CONSTRAINT [PK_ISOControls]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOIndexCriterias'
ALTER TABLE [dbo].[ISOIndexCriterias]
ADD CONSTRAINT [PK_ISOIndexCriterias]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOIndexes'
ALTER TABLE [dbo].[ISOIndexes]
ADD CONSTRAINT [PK_ISOIndexes]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOIndexModules'
ALTER TABLE [dbo].[ISOIndexModules]
ADD CONSTRAINT [PK_ISOIndexModules]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOMeetings'
ALTER TABLE [dbo].[ISOMeetings]
ADD CONSTRAINT [PK_ISOMeetings]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOStandardLibraries'
ALTER TABLE [dbo].[ISOStandardLibraries]
ADD CONSTRAINT [PK_ISOStandardLibraries]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOStandardModules'
ALTER TABLE [dbo].[ISOStandardModules]
ADD CONSTRAINT [PK_ISOStandardModules]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOStandards'
ALTER TABLE [dbo].[ISOStandards]
ADD CONSTRAINT [PK_ISOStandards]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'Tutorials'
ALTER TABLE [dbo].[Tutorials]
ADD CONSTRAINT [PK_Tutorials]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterDepartmentRequirmentAttachments'
ALTER TABLE [dbo].[CenterDepartmentRequirmentAttachments]
ADD CONSTRAINT [PK_CenterDepartmentRequirmentAttachments]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterDepartmentRequirmentCategories'
ALTER TABLE [dbo].[CenterDepartmentRequirmentCategories]
ADD CONSTRAINT [PK_CenterDepartmentRequirmentCategories]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterDepartmentRequirments'
ALTER TABLE [dbo].[CenterDepartmentRequirments]
ADD CONSTRAINT [PK_CenterDepartmentRequirments]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterAuditAnswers'
ALTER TABLE [dbo].[CenterAuditAnswers]
ADD CONSTRAINT [PK_CenterAuditAnswers]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterAuditCategoryQuestions'
ALTER TABLE [dbo].[CenterAuditCategoryQuestions]
ADD CONSTRAINT [PK_CenterAuditCategoryQuestions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterAuditQuestions'
ALTER TABLE [dbo].[CenterAuditQuestions]
ADD CONSTRAINT [PK_CenterAuditQuestions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterKPICriteriaCategories'
ALTER TABLE [dbo].[CenterKPICriteriaCategories]
ADD CONSTRAINT [PK_CenterKPICriteriaCategories]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterKPICriteriaPoints'
ALTER TABLE [dbo].[CenterKPICriteriaPoints]
ADD CONSTRAINT [PK_CenterKPICriteriaPoints]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'CenterKPICriterias'
ALTER TABLE [dbo].[CenterKPICriterias]
ADD CONSTRAINT [PK_CenterKPICriterias]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISONaceCodes'
ALTER TABLE [dbo].[ISONaceCodes]
ADD CONSTRAINT [PK_ISONaceCodes]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'ISOIndexFunctions'
ALTER TABLE [dbo].[ISOIndexFunctions]
ADD CONSTRAINT [PK_ISOIndexFunctions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [CenterModuleID] in table 'CustomerSystemModules'
ALTER TABLE [dbo].[CustomerSystemModules]
ADD CONSTRAINT [FK_CustomerSystemModules_CenterModules1]
    FOREIGN KEY ([CenterModuleID])
    REFERENCES [dbo].[CenterModules]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CustomerSystemModules_CenterModules1'
CREATE INDEX [IX_FK_CustomerSystemModules_CenterModules1]
ON [dbo].[CustomerSystemModules]
    ([CenterModuleID]);
GO

-- Creating foreign key on [CenterModuleID] in table 'ISOStandardModules'
ALTER TABLE [dbo].[ISOStandardModules]
ADD CONSTRAINT [FK_dbo_ISOModules_dbo_CenterModules_CenterModuleID]
    FOREIGN KEY ([CenterModuleID])
    REFERENCES [dbo].[CenterModules]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_ISOModules_dbo_CenterModules_CenterModuleID'
CREATE INDEX [IX_FK_dbo_ISOModules_dbo_CenterModules_CenterModuleID]
ON [dbo].[ISOStandardModules]
    ([CenterModuleID]);
GO

-- Creating foreign key on [CenterModuleID] in table 'ISOIndexModules'
ALTER TABLE [dbo].[ISOIndexModules]
ADD CONSTRAINT [FK_ISOClauseModules_CenterModules]
    FOREIGN KEY ([CenterModuleID])
    REFERENCES [dbo].[CenterModules]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOClauseModules_CenterModules'
CREATE INDEX [IX_FK_ISOClauseModules_CenterModules]
ON [dbo].[ISOIndexModules]
    ([CenterModuleID]);
GO

-- Creating foreign key on [CenterRiskCategoryID] in table 'CenterRisks'
ALTER TABLE [dbo].[CenterRisks]
ADD CONSTRAINT [FK_Risk_RiskCategories]
    FOREIGN KEY ([CenterRiskCategoryID])
    REFERENCES [dbo].[CenterRiskCategories]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_Risk_RiskCategories'
CREATE INDEX [IX_FK_Risk_RiskCategories]
ON [dbo].[CenterRisks]
    ([CenterRiskCategoryID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'CenterRiskCategories'
ALTER TABLE [dbo].[CenterRiskCategories]
ADD CONSTRAINT [FK_RiskCategories_ISOStandards]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_RiskCategories_ISOStandards'
CREATE INDEX [IX_FK_RiskCategories_ISOStandards]
ON [dbo].[CenterRiskCategories]
    ([ISOStandardID]);
GO

-- Creating foreign key on [CenterRiskMethodID] in table 'CenterRiskTreatments'
ALTER TABLE [dbo].[CenterRiskTreatments]
ADD CONSTRAINT [FK_CenterRiskTreatments_CenterRiskMethods]
    FOREIGN KEY ([CenterRiskMethodID])
    REFERENCES [dbo].[CenterRiskMethods]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterRiskTreatments_CenterRiskMethods'
CREATE INDEX [IX_FK_CenterRiskTreatments_CenterRiskMethods]
ON [dbo].[CenterRiskTreatments]
    ([CenterRiskMethodID]);
GO

-- Creating foreign key on [CenterRiskID] in table 'CenterRiskTreatments'
ALTER TABLE [dbo].[CenterRiskTreatments]
ADD CONSTRAINT [FK_CenterRiskTreatments_CenterRisks]
    FOREIGN KEY ([CenterRiskID])
    REFERENCES [dbo].[CenterRisks]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterRiskTreatments_CenterRisks'
CREATE INDEX [IX_FK_CenterRiskTreatments_CenterRisks]
ON [dbo].[CenterRiskTreatments]
    ([CenterRiskID]);
GO

-- Creating foreign key on [CenterSystemID] in table 'CustomerSystems'
ALTER TABLE [dbo].[CustomerSystems]
ADD CONSTRAINT [FK_CustomerSystems_CenterSystems]
    FOREIGN KEY ([CenterSystemID])
    REFERENCES [dbo].[CenterSystems]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CustomerSystems_CenterSystems'
CREATE INDEX [IX_FK_CustomerSystems_CenterSystems]
ON [dbo].[CustomerSystems]
    ([CenterSystemID]);
GO

-- Creating foreign key on [CustomerSystemID] in table 'CustomerSystemModules'
ALTER TABLE [dbo].[CustomerSystemModules]
ADD CONSTRAINT [FK_CustomerSystemModules_CustomerSystems1]
    FOREIGN KEY ([CustomerSystemID])
    REFERENCES [dbo].[CustomerSystems]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CustomerSystemModules_CustomerSystems1'
CREATE INDEX [IX_FK_CustomerSystemModules_CustomerSystems1]
ON [dbo].[CustomerSystemModules]
    ([CustomerSystemID]);
GO

-- Creating foreign key on [FileID] in table 'CustomerSystems'
ALTER TABLE [dbo].[CustomerSystems]
ADD CONSTRAINT [FK_CustomerSystems_Files]
    FOREIGN KEY ([FileID])
    REFERENCES [dbo].[Files]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CustomerSystems_Files'
CREATE INDEX [IX_FK_CustomerSystems_Files]
ON [dbo].[CustomerSystems]
    ([FileID]);
GO

-- Creating foreign key on [FileID] in table 'Tutorials'
ALTER TABLE [dbo].[Tutorials]
ADD CONSTRAINT [FK_Tutorials_AttachmentFiles]
    FOREIGN KEY ([FileID])
    REFERENCES [dbo].[Files]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_Tutorials_AttachmentFiles'
CREATE INDEX [IX_FK_Tutorials_AttachmentFiles]
ON [dbo].[Tutorials]
    ([FileID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'ISOControls'
ALTER TABLE [dbo].[ISOControls]
ADD CONSTRAINT [FK_RiskTempControls_ISOStandards]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_RiskTempControls_ISOStandards'
CREATE INDEX [IX_FK_RiskTempControls_ISOStandards]
ON [dbo].[ISOControls]
    ([ISOStandardID]);
GO

-- Creating foreign key on [ISOIndexID] in table 'ISOIndexCriterias'
ALTER TABLE [dbo].[ISOIndexCriterias]
ADD CONSTRAINT [FK_ISOClauseCriterias_ISOClauses]
    FOREIGN KEY ([ISOIndexID])
    REFERENCES [dbo].[ISOIndexes]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOClauseCriterias_ISOClauses'
CREATE INDEX [IX_FK_ISOClauseCriterias_ISOClauses]
ON [dbo].[ISOIndexCriterias]
    ([ISOIndexID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'ISOIndexes'
ALTER TABLE [dbo].[ISOIndexes]
ADD CONSTRAINT [FK_dbo_ISOStandards_dbo_ISOes_ISOID]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_ISOStandards_dbo_ISOes_ISOID'
CREATE INDEX [IX_FK_dbo_ISOStandards_dbo_ISOes_ISOID]
ON [dbo].[ISOIndexes]
    ([ISOStandardID]);
GO

-- Creating foreign key on [ISOIndexID] in table 'ISOIndexModules'
ALTER TABLE [dbo].[ISOIndexModules]
ADD CONSTRAINT [FK_ISOClauseModules_ISOClauses]
    FOREIGN KEY ([ISOIndexID])
    REFERENCES [dbo].[ISOIndexes]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOClauseModules_ISOClauses'
CREATE INDEX [IX_FK_ISOClauseModules_ISOClauses]
ON [dbo].[ISOIndexModules]
    ([ISOIndexID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'ISOMeetings'
ALTER TABLE [dbo].[ISOMeetings]
ADD CONSTRAINT [FK_dbo_ISOMeetings_dbo_ISOes_ISOID]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_ISOMeetings_dbo_ISOes_ISOID'
CREATE INDEX [IX_FK_dbo_ISOMeetings_dbo_ISOes_ISOID]
ON [dbo].[ISOMeetings]
    ([ISOStandardID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'ISOStandardLibraries'
ALTER TABLE [dbo].[ISOStandardLibraries]
ADD CONSTRAINT [FK_ISOStandardLibraries_ISOStandards]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOStandardLibraries_ISOStandards'
CREATE INDEX [IX_FK_ISOStandardLibraries_ISOStandards]
ON [dbo].[ISOStandardLibraries]
    ([ISOStandardID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'ISOStandardModules'
ALTER TABLE [dbo].[ISOStandardModules]
ADD CONSTRAINT [FK_dbo_ISOModules_dbo_ISOes_ISOID]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_ISOModules_dbo_ISOes_ISOID'
CREATE INDEX [IX_FK_dbo_ISOModules_dbo_ISOes_ISOID]
ON [dbo].[ISOStandardModules]
    ([ISOStandardID]);
GO

-- Creating foreign key on [CenterDepartmentRequirmentID] in table 'CenterDepartmentRequirmentAttachments'
ALTER TABLE [dbo].[CenterDepartmentRequirmentAttachments]
ADD CONSTRAINT [FK_DepartmentRequirmentAttachments_DepartmentRequirments]
    FOREIGN KEY ([CenterDepartmentRequirmentID])
    REFERENCES [dbo].[CenterDepartmentRequirments]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_DepartmentRequirmentAttachments_DepartmentRequirments'
CREATE INDEX [IX_FK_DepartmentRequirmentAttachments_DepartmentRequirments]
ON [dbo].[CenterDepartmentRequirmentAttachments]
    ([CenterDepartmentRequirmentID]);
GO

-- Creating foreign key on [CenterDepartmentRequirmentCategoryID] in table 'CenterDepartmentRequirments'
ALTER TABLE [dbo].[CenterDepartmentRequirments]
ADD CONSTRAINT [FK_CenterDepartmentRequirments_CenterDepartmentRequirmentCategories]
    FOREIGN KEY ([CenterDepartmentRequirmentCategoryID])
    REFERENCES [dbo].[CenterDepartmentRequirmentCategories]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterDepartmentRequirments_CenterDepartmentRequirmentCategories'
CREATE INDEX [IX_FK_CenterDepartmentRequirments_CenterDepartmentRequirmentCategories]
ON [dbo].[CenterDepartmentRequirments]
    ([CenterDepartmentRequirmentCategoryID]);
GO

-- Creating foreign key on [ISOStandardID] in table 'CenterDepartmentRequirments'
ALTER TABLE [dbo].[CenterDepartmentRequirments]
ADD CONSTRAINT [FK_CenterDepartmentRequirments_ISOStandards]
    FOREIGN KEY ([ISOStandardID])
    REFERENCES [dbo].[ISOStandards]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterDepartmentRequirments_ISOStandards'
CREATE INDEX [IX_FK_CenterDepartmentRequirments_ISOStandards]
ON [dbo].[CenterDepartmentRequirments]
    ([ISOStandardID]);
GO

-- Creating foreign key on [CenterAuditQuestionID] in table 'CenterAuditAnswers'
ALTER TABLE [dbo].[CenterAuditAnswers]
ADD CONSTRAINT [FK_CenterAuditAnswers_CenterAuditQuestions]
    FOREIGN KEY ([CenterAuditQuestionID])
    REFERENCES [dbo].[CenterAuditQuestions]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterAuditAnswers_CenterAuditQuestions'
CREATE INDEX [IX_FK_CenterAuditAnswers_CenterAuditQuestions]
ON [dbo].[CenterAuditAnswers]
    ([CenterAuditQuestionID]);
GO

-- Creating foreign key on [CenterAuditCategoryQuestionID] in table 'CenterAuditQuestions'
ALTER TABLE [dbo].[CenterAuditQuestions]
ADD CONSTRAINT [FK_CenterAuditQuestions_CenterAuditCategoryQuestions]
    FOREIGN KEY ([CenterAuditCategoryQuestionID])
    REFERENCES [dbo].[CenterAuditCategoryQuestions]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterAuditQuestions_CenterAuditCategoryQuestions'
CREATE INDEX [IX_FK_CenterAuditQuestions_CenterAuditCategoryQuestions]
ON [dbo].[CenterAuditQuestions]
    ([CenterAuditCategoryQuestionID]);
GO

-- Creating foreign key on [CenterKPICriteriaCategoryID] in table 'CenterKPICriterias'
ALTER TABLE [dbo].[CenterKPICriterias]
ADD CONSTRAINT [FK_CenterKPICriterias_CenterKPICriteriaCategories]
    FOREIGN KEY ([CenterKPICriteriaCategoryID])
    REFERENCES [dbo].[CenterKPICriteriaCategories]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterKPICriterias_CenterKPICriteriaCategories'
CREATE INDEX [IX_FK_CenterKPICriterias_CenterKPICriteriaCategories]
ON [dbo].[CenterKPICriterias]
    ([CenterKPICriteriaCategoryID]);
GO

-- Creating foreign key on [CenterKPICriteriaID] in table 'CenterKPICriteriaPoints'
ALTER TABLE [dbo].[CenterKPICriteriaPoints]
ADD CONSTRAINT [FK_CenterKPICriteriaPoints_CenterKPICriterias]
    FOREIGN KEY ([CenterKPICriteriaID])
    REFERENCES [dbo].[CenterKPICriterias]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterKPICriteriaPoints_CenterKPICriterias'
CREATE INDEX [IX_FK_CenterKPICriteriaPoints_CenterKPICriterias]
ON [dbo].[CenterKPICriteriaPoints]
    ([CenterKPICriteriaID]);
GO

-- Creating foreign key on [ISONaceCodeID] in table 'CenterAuditCategoryQuestions'
ALTER TABLE [dbo].[CenterAuditCategoryQuestions]
ADD CONSTRAINT [FK_CenterAuditCategoryQuestions_ISONaceCodes]
    FOREIGN KEY ([ISONaceCodeID])
    REFERENCES [dbo].[ISONaceCodes]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterAuditCategoryQuestions_ISONaceCodes'
CREATE INDEX [IX_FK_CenterAuditCategoryQuestions_ISONaceCodes]
ON [dbo].[CenterAuditCategoryQuestions]
    ([ISONaceCodeID]);
GO

-- Creating foreign key on [ISONaceCodeID] in table 'CenterKPICriteriaCategories'
ALTER TABLE [dbo].[CenterKPICriteriaCategories]
ADD CONSTRAINT [FK_CenterKPICriteriaCategories_ISONaceCodes]
    FOREIGN KEY ([ISONaceCodeID])
    REFERENCES [dbo].[ISONaceCodes]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_CenterKPICriteriaCategories_ISONaceCodes'
CREATE INDEX [IX_FK_CenterKPICriteriaCategories_ISONaceCodes]
ON [dbo].[CenterKPICriteriaCategories]
    ([ISONaceCodeID]);
GO

-- Creating foreign key on [CenterFunctionID] in table 'ISOIndexFunctions'
ALTER TABLE [dbo].[ISOIndexFunctions]
ADD CONSTRAINT [FK_ISOIndexFunctions_CenterFunctions]
    FOREIGN KEY ([CenterFunctionID])
    REFERENCES [dbo].[CenterFunctions]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOIndexFunctions_CenterFunctions'
CREATE INDEX [IX_FK_ISOIndexFunctions_CenterFunctions]
ON [dbo].[ISOIndexFunctions]
    ([CenterFunctionID]);
GO

-- Creating foreign key on [ISOIndexID] in table 'ISOIndexFunctions'
ALTER TABLE [dbo].[ISOIndexFunctions]
ADD CONSTRAINT [FK_ISOIndexFunctions_ISOIndexes]
    FOREIGN KEY ([ISOIndexID])
    REFERENCES [dbo].[ISOIndexes]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ISOIndexFunctions_ISOIndexes'
CREATE INDEX [IX_FK_ISOIndexFunctions_ISOIndexes]
ON [dbo].[ISOIndexFunctions]
    ([ISOIndexID]);
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------