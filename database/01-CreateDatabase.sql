/*
 * Examination Results Processing Database
 * Project #9 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, Functions
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'ExamDB')
BEGIN
    ALTER DATABASE ExamDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ExamDB;
END
GO

CREATE DATABASE ExamDB
ON PRIMARY
(
    NAME = 'ExamDB_Data',
    FILENAME = 'C:\SQLData\ExamDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'ExamDB_Log',
    FILENAME = 'C:\SQLData\ExamDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE ExamDB SET RECOVERY SIMPLE;
ALTER DATABASE ExamDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE ExamDB;
GO

PRINT 'Database ExamDB created successfully';
PRINT 'Project: Examination Results Processing Database';
PRINT 'Description: Automated exam result calculations and transcripts';
GO
