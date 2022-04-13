
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 08/24/2021 13:14:26
-- Generated from EDMX file: D:\sources\Repos\DoAn2021\iso-online\iERP.CORE\iERP.Base\iERPCoreModel.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [iERP_CORE];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[FK_SystemOrganizations_SystemRoles]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SystemOrganizations] DROP CONSTRAINT [FK_SystemOrganizations_SystemRoles];
GO
IF OBJECT_ID(N'[dbo].[FK_SystemOrganizations_SystemUsers]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SystemOrganizations] DROP CONSTRAINT [FK_SystemOrganizations_SystemUsers];
GO
IF OBJECT_ID(N'[dbo].[FK_SystemPermissions_SystemRoles]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SystemPermissions] DROP CONSTRAINT [FK_SystemPermissions_SystemRoles];
GO
IF OBJECT_ID(N'[dbo].[FK_SystemRoles_SystemGroups]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SystemRoles] DROP CONSTRAINT [FK_SystemRoles_SystemGroups];
GO
IF OBJECT_ID(N'[dbo].[FK_SystemUsers_SystemUserInfomations]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[SystemUsers] DROP CONSTRAINT [FK_SystemUsers_SystemUserInfomations];
GO

-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[SystemActions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemActions];
GO
IF OBJECT_ID(N'[dbo].[SystemCustomers]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemCustomers];
GO
IF OBJECT_ID(N'[dbo].[SystemFunctions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemFunctions];
GO
IF OBJECT_ID(N'[dbo].[SystemGroups]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemGroups];
GO
IF OBJECT_ID(N'[dbo].[SystemModules]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemModules];
GO
IF OBJECT_ID(N'[dbo].[SystemOrganizations]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemOrganizations];
GO
IF OBJECT_ID(N'[dbo].[SystemPermissions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemPermissions];
GO
IF OBJECT_ID(N'[dbo].[SystemRoles]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemRoles];
GO
IF OBJECT_ID(N'[dbo].[SystemUserInfomations]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemUserInfomations];
GO
IF OBJECT_ID(N'[dbo].[SystemUsers]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemUsers];
GO

-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'SystemActions'
CREATE TABLE [dbo].[SystemActions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(100)  NOT NULL,
    [Name] nvarchar(100)  NOT NULL,
    [ModuleCode] nvarchar(100)  NOT NULL,
    [FunctionCode] nvarchar(100)  NOT NULL,
    [IsActive] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemCustomers'
CREATE TABLE [dbo].[SystemCustomers] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [GUID] uniqueidentifier  NULL,
    [Name] nvarchar(50)  NOT NULL,
    [Email] nvarchar(50)  NOT NULL,
    [Phone] nvarchar(50)  NOT NULL,
    [Address] nvarchar(50)  NULL,
    [Company] nvarchar(50)  NULL,
    [CountryID] int  NULL,
    [IsActive] bit  NULL,
    [ActiveAt] datetime  NULL,
    [Code] nvarchar(50)  NULL,
    [DatabaseName] nvarchar(50)  NULL,
    [DatabaseDataSource] nvarchar(50)  NULL,
    [DatabaseUserID] nvarchar(50)  NULL,
    [DatabasePassword] nvarchar(50)  NULL,
    [Logo] nvarchar(max)  NULL,
    [CreateAt] datetime  NULL,
    [CreateBy] int  NULL,
    [UpdateAt] datetime  NULL,
    [UpdateBy] int  NULL
);
GO

-- Creating table 'SystemFunctions'
CREATE TABLE [dbo].[SystemFunctions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(100)  NOT NULL,
    [Name] nvarchar(100)  NOT NULL,
    [ModuleCode] nvarchar(100)  NOT NULL,
    [ParentCode] nvarchar(100)  NULL,
    [IsGroup] bit  NOT NULL,
    [Url] nvarchar(200)  NULL,
    [IsActive] bit  NOT NULL,
    [IsShow] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Icon] nvarchar(50)  NULL,
    [Position] int  NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemGroups'
CREATE TABLE [dbo].[SystemGroups] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ParentID] int  NOT NULL,
    [Name] nvarchar(50)  NOT NULL,
    [IsActive] bit  NOT NULL,
    [Description] nvarchar(50)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemModules'
CREATE TABLE [dbo].[SystemModules] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(100)  NOT NULL,
    [Name] nvarchar(100)  NOT NULL,
    [IsActive] bit  NOT NULL,
    [IsShow] bit  NOT NULL,
    [IsDelete] bit  NOT NULL,
    [Icon] nvarchar(50)  NULL,
    [Position] int  NULL,
    [Description] nvarchar(max)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemOrganizations'
CREATE TABLE [dbo].[SystemOrganizations] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [UserID] int  NOT NULL,
    [RoleID] int  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL
);
GO

-- Creating table 'SystemPermissions'
CREATE TABLE [dbo].[SystemPermissions] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [ActionID] int  NOT NULL,
    [RoleID] int  NOT NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL
);
GO

-- Creating table 'SystemRoles'
CREATE TABLE [dbo].[SystemRoles] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [GroupID] int  NOT NULL,
    [Name] nvarchar(50)  NOT NULL,
    [IsActive] bit  NOT NULL,
    [Description] nvarchar(50)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemUserInfomations'
CREATE TABLE [dbo].[SystemUserInfomations] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [Birthday] datetime  NULL,
    [Address] nvarchar(50)  NULL,
    [Phone] nvarchar(50)  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- Creating table 'SystemUsers'
CREATE TABLE [dbo].[SystemUsers] (
    [ID] int IDENTITY(1,1) NOT NULL,
    [FullName] nvarchar(50)  NOT NULL,
    [Account] nvarchar(50)  NOT NULL,
    [Password] nvarchar(50)  NOT NULL,
    [Email] nvarchar(50)  NOT NULL,
    [IsActive] bit  NOT NULL,
    [ActiveAt] datetime  NULL,
    [InfoID] int  NULL,
    [CreateBy] int  NULL,
    [CreateAt] datetime  NULL,
    [UpdateBy] int  NULL,
    [UpdateAt] datetime  NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [ID] in table 'SystemActions'
ALTER TABLE [dbo].[SystemActions]
ADD CONSTRAINT [PK_SystemActions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemCustomers'
ALTER TABLE [dbo].[SystemCustomers]
ADD CONSTRAINT [PK_SystemCustomers]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemFunctions'
ALTER TABLE [dbo].[SystemFunctions]
ADD CONSTRAINT [PK_SystemFunctions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemGroups'
ALTER TABLE [dbo].[SystemGroups]
ADD CONSTRAINT [PK_SystemGroups]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemModules'
ALTER TABLE [dbo].[SystemModules]
ADD CONSTRAINT [PK_SystemModules]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemOrganizations'
ALTER TABLE [dbo].[SystemOrganizations]
ADD CONSTRAINT [PK_SystemOrganizations]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemPermissions'
ALTER TABLE [dbo].[SystemPermissions]
ADD CONSTRAINT [PK_SystemPermissions]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemRoles'
ALTER TABLE [dbo].[SystemRoles]
ADD CONSTRAINT [PK_SystemRoles]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemUserInfomations'
ALTER TABLE [dbo].[SystemUserInfomations]
ADD CONSTRAINT [PK_SystemUserInfomations]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- Creating primary key on [ID] in table 'SystemUsers'
ALTER TABLE [dbo].[SystemUsers]
ADD CONSTRAINT [PK_SystemUsers]
    PRIMARY KEY CLUSTERED ([ID] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [GroupID] in table 'SystemRoles'
ALTER TABLE [dbo].[SystemRoles]
ADD CONSTRAINT [FK_SystemRoles_SystemGroups]
    FOREIGN KEY ([GroupID])
    REFERENCES [dbo].[SystemGroups]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_SystemRoles_SystemGroups'
CREATE INDEX [IX_FK_SystemRoles_SystemGroups]
ON [dbo].[SystemRoles]
    ([GroupID]);
GO

-- Creating foreign key on [RoleID] in table 'SystemOrganizations'
ALTER TABLE [dbo].[SystemOrganizations]
ADD CONSTRAINT [FK_SystemOrganizations_SystemRoles]
    FOREIGN KEY ([RoleID])
    REFERENCES [dbo].[SystemRoles]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_SystemOrganizations_SystemRoles'
CREATE INDEX [IX_FK_SystemOrganizations_SystemRoles]
ON [dbo].[SystemOrganizations]
    ([RoleID]);
GO

-- Creating foreign key on [UserID] in table 'SystemOrganizations'
ALTER TABLE [dbo].[SystemOrganizations]
ADD CONSTRAINT [FK_SystemOrganizations_SystemUsers]
    FOREIGN KEY ([UserID])
    REFERENCES [dbo].[SystemUsers]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_SystemOrganizations_SystemUsers'
CREATE INDEX [IX_FK_SystemOrganizations_SystemUsers]
ON [dbo].[SystemOrganizations]
    ([UserID]);
GO

-- Creating foreign key on [RoleID] in table 'SystemPermissions'
ALTER TABLE [dbo].[SystemPermissions]
ADD CONSTRAINT [FK_SystemPermissions_SystemRoles]
    FOREIGN KEY ([RoleID])
    REFERENCES [dbo].[SystemRoles]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_SystemPermissions_SystemRoles'
CREATE INDEX [IX_FK_SystemPermissions_SystemRoles]
ON [dbo].[SystemPermissions]
    ([RoleID]);
GO

-- Creating foreign key on [InfoID] in table 'SystemUsers'
ALTER TABLE [dbo].[SystemUsers]
ADD CONSTRAINT [FK_SystemUsers_SystemUserInfomations]
    FOREIGN KEY ([InfoID])
    REFERENCES [dbo].[SystemUserInfomations]
        ([ID])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_SystemUsers_SystemUserInfomations'
CREATE INDEX [IX_FK_SystemUsers_SystemUserInfomations]
ON [dbo].[SystemUsers]
    ([InfoID]);
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------