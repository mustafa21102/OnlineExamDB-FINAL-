USE [master]
GO
/****** Object:  Database [OnlineExamDB]    Script Date: 12/7/2025 6:39:30 PM ******/
CREATE DATABASE [OnlineExamDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'OnlineExamDB', FILENAME = N'C:\Users\mosto\OnlineExamDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'OnlineExamDB_log', FILENAME = N'C:\Users\mosto\OnlineExamDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [OnlineExamDB] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [OnlineExamDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [OnlineExamDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [OnlineExamDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [OnlineExamDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [OnlineExamDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [OnlineExamDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [OnlineExamDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [OnlineExamDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [OnlineExamDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [OnlineExamDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [OnlineExamDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [OnlineExamDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [OnlineExamDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [OnlineExamDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [OnlineExamDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [OnlineExamDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [OnlineExamDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [OnlineExamDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [OnlineExamDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [OnlineExamDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [OnlineExamDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [OnlineExamDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [OnlineExamDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [OnlineExamDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [OnlineExamDB] SET  MULTI_USER 
GO
ALTER DATABASE [OnlineExamDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [OnlineExamDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [OnlineExamDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [OnlineExamDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [OnlineExamDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [OnlineExamDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [OnlineExamDB] SET QUERY_STORE = OFF
GO
USE [OnlineExamDB]
GO
/****** Object:  Table [dbo].[Exams]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Exams](
	[ExamId] [int] IDENTITY(1,1) NOT NULL,
	[CreatedBy] [int] NOT NULL,
	[Title] [nvarchar](200) NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[DurationMinutes] [int] NOT NULL,
	[PassingScore] [decimal](5, 2) NULL,
	[IsActive] [bit] NULL,
	[StartDate] [datetime2](7) NULL,
	[ExamDate] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[ExamId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[StudentAttempts]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[StudentAttempts](
	[AttemptId] [int] IDENTITY(1,1) NOT NULL,
	[ExamId] [int] NOT NULL,
	[UserId] [int] NOT NULL,
	[StartTime] [datetime2](7) NOT NULL,
	[EndTime] [datetime2](7) NULL,
	[TotalScore] [decimal](5, 2) NULL,
	[Status] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[AttemptId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_MyStudentResults]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vw_MyStudentResults]
AS
SELECT e.Title, sa.StartTime, sa.TotalScore, sa.Status
FROM [dbo].[StudentAttempts] sa
JOIN [dbo].[Exams] e ON sa.ExamId = e.ExamId;

GO
/****** Object:  Table [dbo].[AntiCheatLogs]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AntiCheatLogs](
	[LogId] [int] IDENTITY(1,1) NOT NULL,
	[AttemptId] [int] NOT NULL,
	[EventTime] [datetime2](7) NULL,
	[EventType] [varchar](50) NOT NULL,
	[BrowserData] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[LogId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AttemptAnswers]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AttemptAnswers](
	[AnswerId] [int] IDENTITY(1,1) NOT NULL,
	[AttemptId] [int] NOT NULL,
	[QuestionId] [int] NOT NULL,
	[SelectedOptionId] [int] NULL,
	[TextResponse] [nvarchar](max) NULL,
	[IsCorrect] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[AnswerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ExamQuestionPool]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ExamQuestionPool](
	[PoolId] [int] IDENTITY(1,1) NOT NULL,
	[ExamId] [int] NOT NULL,
	[QuestionId] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[PoolId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GradeAuditLog]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GradeAuditLog](
	[AuditId] [int] IDENTITY(1,1) NOT NULL,
	[AttemptId] [int] NULL,
	[OldScore] [decimal](5, 2) NULL,
	[NewScore] [decimal](5, 2) NULL,
	[ChangedAt] [datetime2](7) NULL,
	[ChangedByUser] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[AuditId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[QuestionOptions]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[QuestionOptions](
	[OptionId] [int] IDENTITY(1,1) NOT NULL,
	[QuestionId] [int] NOT NULL,
	[OptionText] [nvarchar](max) NOT NULL,
	[IsCorrect] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[OptionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Questions]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Questions](
	[QuestionId] [int] IDENTITY(1,1) NOT NULL,
	[AuthorId] [int] NOT NULL,
	[Topic] [nvarchar](50) NULL,
	[Text] [nvarchar](max) NOT NULL,
	[Difficulty] [tinyint] NULL,
	[Type] [varchar](20) NULL,
	[CreatedAt] [datetime2](7) NULL,
	[ExamId] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[QuestionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 12/7/2025 6:39:30 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[Password] [nvarchar](100) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[Role] [varchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AntiCheatLogs] ADD  DEFAULT (sysutcdatetime()) FOR [EventTime]
GO
ALTER TABLE [dbo].[Exams] ADD  DEFAULT ((50.00)) FOR [PassingScore]
GO
ALTER TABLE [dbo].[Exams] ADD  DEFAULT ((0)) FOR [IsActive]
GO
ALTER TABLE [dbo].[GradeAuditLog] ADD  DEFAULT (sysutcdatetime()) FOR [ChangedAt]
GO
ALTER TABLE [dbo].[GradeAuditLog] ADD  DEFAULT (suser_sname()) FOR [ChangedByUser]
GO
ALTER TABLE [dbo].[QuestionOptions] ADD  DEFAULT ((0)) FOR [IsCorrect]
GO
ALTER TABLE [dbo].[Questions] ADD  DEFAULT ((1)) FOR [Difficulty]
GO
ALTER TABLE [dbo].[Questions] ADD  DEFAULT ('MCQ') FOR [Type]
GO
ALTER TABLE [dbo].[Questions] ADD  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[StudentAttempts] ADD  DEFAULT (sysutcdatetime()) FOR [StartTime]
GO
ALTER TABLE [dbo].[StudentAttempts] ADD  DEFAULT ('InProgress') FOR [Status]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[AntiCheatLogs]  WITH CHECK ADD  CONSTRAINT [FK_Logs_Attempt] FOREIGN KEY([AttemptId])
REFERENCES [dbo].[StudentAttempts] ([AttemptId])
GO
ALTER TABLE [dbo].[AntiCheatLogs] CHECK CONSTRAINT [FK_Logs_Attempt]
GO
ALTER TABLE [dbo].[AttemptAnswers]  WITH CHECK ADD  CONSTRAINT [FK_Answers_Attempt] FOREIGN KEY([AttemptId])
REFERENCES [dbo].[StudentAttempts] ([AttemptId])
GO
ALTER TABLE [dbo].[AttemptAnswers] CHECK CONSTRAINT [FK_Answers_Attempt]
GO
ALTER TABLE [dbo].[AttemptAnswers]  WITH CHECK ADD  CONSTRAINT [FK_Answers_Option] FOREIGN KEY([SelectedOptionId])
REFERENCES [dbo].[QuestionOptions] ([OptionId])
GO
ALTER TABLE [dbo].[AttemptAnswers] CHECK CONSTRAINT [FK_Answers_Option]
GO
ALTER TABLE [dbo].[AttemptAnswers]  WITH CHECK ADD  CONSTRAINT [FK_Answers_Question] FOREIGN KEY([QuestionId])
REFERENCES [dbo].[Questions] ([QuestionId])
GO
ALTER TABLE [dbo].[AttemptAnswers] CHECK CONSTRAINT [FK_Answers_Question]
GO
ALTER TABLE [dbo].[ExamQuestionPool]  WITH CHECK ADD  CONSTRAINT [FK_Pool_Exams] FOREIGN KEY([ExamId])
REFERENCES [dbo].[Exams] ([ExamId])
GO
ALTER TABLE [dbo].[ExamQuestionPool] CHECK CONSTRAINT [FK_Pool_Exams]
GO
ALTER TABLE [dbo].[ExamQuestionPool]  WITH CHECK ADD  CONSTRAINT [FK_Pool_Questions] FOREIGN KEY([QuestionId])
REFERENCES [dbo].[Questions] ([QuestionId])
GO
ALTER TABLE [dbo].[ExamQuestionPool] CHECK CONSTRAINT [FK_Pool_Questions]
GO
ALTER TABLE [dbo].[Exams]  WITH CHECK ADD  CONSTRAINT [FK_Exams_Users] FOREIGN KEY([CreatedBy])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Exams] CHECK CONSTRAINT [FK_Exams_Users]
GO
ALTER TABLE [dbo].[QuestionOptions]  WITH CHECK ADD  CONSTRAINT [FK_Options_Questions] FOREIGN KEY([QuestionId])
REFERENCES [dbo].[Questions] ([QuestionId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[QuestionOptions] CHECK CONSTRAINT [FK_Options_Questions]
GO
ALTER TABLE [dbo].[Questions]  WITH CHECK ADD  CONSTRAINT [FK_Questions_Exams] FOREIGN KEY([ExamId])
REFERENCES [dbo].[Exams] ([ExamId])
GO
ALTER TABLE [dbo].[Questions] CHECK CONSTRAINT [FK_Questions_Exams]
GO
ALTER TABLE [dbo].[Questions]  WITH CHECK ADD  CONSTRAINT [FK_Questions_Users] FOREIGN KEY([AuthorId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Questions] CHECK CONSTRAINT [FK_Questions_Users]
GO
ALTER TABLE [dbo].[StudentAttempts]  WITH CHECK ADD  CONSTRAINT [FK_Attempt_Exams] FOREIGN KEY([ExamId])
REFERENCES [dbo].[Exams] ([ExamId])
GO
ALTER TABLE [dbo].[StudentAttempts] CHECK CONSTRAINT [FK_Attempt_Exams]
GO
ALTER TABLE [dbo].[StudentAttempts]  WITH CHECK ADD  CONSTRAINT [FK_Attempt_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[StudentAttempts] CHECK CONSTRAINT [FK_Attempt_Users]
GO
ALTER TABLE [dbo].[Questions]  WITH CHECK ADD CHECK  (([Difficulty]>=(1) AND [Difficulty]<=(5)))
GO
ALTER TABLE [dbo].[StudentAttempts]  WITH CHECK ADD  CONSTRAINT [CK_Attempt_Status] CHECK  (([Status]='Flagged' OR [Status]='Completed' OR [Status]='InProgress'))
GO
ALTER TABLE [dbo].[StudentAttempts] CHECK CONSTRAINT [CK_Attempt_Status]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [CK_Users_Role] CHECK  (([Role]='Student' OR [Role]='Instructor' OR [Role]='Admin'))
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [CK_Users_Role]
GO
/****** Object:  StoredProcedure [dbo].[usp_SubmitExamAttempt]    Script Date: 12/7/2025 6:39:31 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_SubmitExamAttempt]
    @AttemptId INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRANSACTION;
    BEGIN TRY
        IF EXISTS (SELECT 1 FROM [dbo].[StudentAttempts] WHERE AttemptId = @AttemptId AND Status = 'Completed')
            THROW 51000, 'Attempt already submitted.', 1;

        DECLARE @CalculatedScore DECIMAL(5,2);
        SELECT @CalculatedScore = ISNULL(SUM(CASE WHEN qo.IsCorrect = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 0)
        FROM [dbo].[AttemptAnswers] aa
        JOIN [dbo].[QuestionOptions] qo ON aa.SelectedOptionId = qo.OptionId
        WHERE aa.AttemptId = @AttemptId;

        UPDATE [dbo].[StudentAttempts]
        SET EndTime = SYSUTCDATETIME(), TotalScore = @CalculatedScore, Status = 'Completed'
        WHERE AttemptId = @AttemptId;

        COMMIT TRANSACTION;
        PRINT 'Exam submitted. Score: ' + CAST(@CalculatedScore AS NVARCHAR(10));
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;

GO
USE [master]
GO
ALTER DATABASE [OnlineExamDB] SET  READ_WRITE 
GO
 /*  Final DB */