CREATE DATABASE BookingStageDB;

USE BookingStageDB;

-- Bảng vai trò người dùng
CREATE TABLE dbo.Role (
    RoleID     INT IDENTITY(1,1) PRIMARY KEY,   -- khoá chính tự tăng 1,1 :contentReference[oaicite:1]{index=1}
    RoleName   VARCHAR(50)   NOT NULL,
    CreatedAt  DATETIME      NOT NULL DEFAULT(GETDATE())
);

-- Bảng khuyến mãi
CREATE TABLE dbo.Promotion (
    PromotionID        INT IDENTITY(1,1) PRIMARY KEY,
    Name               NVARCHAR(100)  NOT NULL,
    Code               VARCHAR(50)    NOT NULL,
    DiscountType       VARCHAR(20)    NOT NULL,
    DiscountValue      DECIMAL(12,2)  NOT NULL,
    MinOrderAmount     DECIMAL(12,2)  NULL,
    MaxDiscount        DECIMAL(12,2)  NULL,
    StartDate          DATETIME       NOT NULL,
    EndDate            DATETIME       NOT NULL,
    Status             VARCHAR(20)    NOT NULL,
    MaxUsage           INT            NULL,
    MaxUsagePerUser    INT            NULL
);

-- Bảng người dùng
CREATE TABLE dbo.[User] (
    UserID        INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100)  NOT NULL,
    Email         VARCHAR(100)   NOT NULL,
    Phone         VARCHAR(20)    NULL,
    PasswordHash  NVARCHAR(255)  NOT NULL,
    RoleID        INT            NOT NULL,
    CreatedAt     DATETIME       NOT NULL DEFAULT(GETDATE()),
    UpdatedAt     DATETIME       NULL,
    LastLogin     DATETIME       NULL,

    CONSTRAINT FK_User_Role
        FOREIGN KEY (RoleID) REFERENCES dbo.Role(RoleID)
);

--Bảng show diễn 
CREATE TABLE dbo.[Show] (
    ShowID         INT IDENTITY(1,1) PRIMARY KEY,
    ShowName       VARCHAR(150)  NOT NULL,
    Description    VARCHAR(255)  NULL,
    DurationMinutes INT          NOT NULL,
    Status         VARCHAR(20)   NOT NULL,
    ShowImage      VARCHAR(500)  NULL,
    CreatedAt      DATETIME      NOT NULL DEFAULT(GETDATE())
);

--Bảng lịch diễn 
CREATE TABLE dbo.ShowSchedule (
    ScheduleID      INT IDENTITY(1,1) PRIMARY KEY,
    ShowID          INT          NOT NULL,
    ShowTime        DATETIME     NOT NULL,
    Status          VARCHAR(20)  NOT NULL,
    CreatedAt       DATETIME     NOT NULL DEFAULT(GETDATE()),

    CONSTRAINT FK_ShowSchedule_Show
        FOREIGN KEY (ShowID) REFERENCES dbo.[Show](ShowID)
);

--Bảng ghế 
CREATE TABLE dbo.Seat (
    SeatID        INT IDENTITY(1,1) PRIMARY KEY,
    SeatNumber    NVARCHAR(10)  NOT NULL,
    SeatType      NVARCHAR(20)  NOT NULL,
    RowLabel      VARCHAR(5)    NOT NULL,
    ColumnNumber  INT           NOT NULL,
    IsActive      BIT           NOT NULL DEFAULT(1),
    CreatedAt     DATETIME      NOT NULL DEFAULT(GETDATE())
);

--Bảng nghệ sĩ 
CREATE TABLE dbo.Artist (
    ArtistID     INT IDENTITY(1,1) PRIMARY KEY,
    Name         VARCHAR(100)  NOT NULL,
    Role         VARCHAR(50)   NULL,
    Bio          VARCHAR(255)  NULL,
    ArtistImage  VARCHAR(500)  NULL
);

--Bảng nghệ sĩ cho buổi biểu diễn
CREATE TABLE dbo.ShowArtist (
    ShowArtistID INT IDENTITY(1,1) PRIMARY KEY,
    ShowID       INT NOT NULL,
    ArtistID     INT NOT NULL,

    CONSTRAINT FK_ShowArtist_Show
        FOREIGN KEY (ShowID) REFERENCES dbo.[Show](ShowID),
    CONSTRAINT FK_ShowArtist_Artist
        FOREIGN KEY (ArtistID) REFERENCES dbo.Artist(ArtistID)
);
-- Bảng Order (Đơn hàng + Thanh toán)
CREATE TABLE dbo.[Order] (
    OrderID         INT IDENTITY(1,1) PRIMARY KEY,
    UserID          INT           NOT NULL,
    PromotionID     INT           NULL,
    
    -- Thông tin giá tiền
    TotalAmount     DECIMAL(12,2) NOT NULL,
    DiscountAmount  DECIMAL(12,2) NOT NULL DEFAULT(0),
    FinalAmount     DECIMAL(12,2) NOT NULL, -- TotalAmount - DiscountAmount
    PromotionCode   VARCHAR(50)   NULL,
    
    -- Thông tin thanh toán (gộp luôn vào Order)
    PaymentMethod      VARCHAR(30)   NULL,     -- 'Cash', 'Card', 'MoMo', 'ZaloPay', 'VNPay'
    PaymentStatus      VARCHAR(20)   NOT NULL, -- 'Pending', 'Success', 'Failed', 'Refunded'
    TransactionCode    VARCHAR(100)  NULL,     -- Mã giao dịch từ cổng thanh toán
    PaidAt             DATETIME      NULL,     -- Thời điểm thanh toán thành công
    
    -- Trạng thái đơn hàng
    Status          VARCHAR(20)   NOT NULL,    -- 'Pending', 'Confirmed', 'Cancelled', 'Completed'
    
    CreatedAt       DATETIME      NOT NULL DEFAULT(GETDATE()),
    UpdatedAt       DATETIME      NULL,

    CONSTRAINT FK_Order_User
        FOREIGN KEY (UserID) REFERENCES dbo.[User](UserID),
    CONSTRAINT FK_Order_Promotion
        FOREIGN KEY (PromotionID) REFERENCES dbo.Promotion(PromotionID)
);

-- Bảng OrderDetail (Chi tiết đơn hàng - từng vé)
CREATE TABLE dbo.OrderDetail (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID       INT           NOT NULL,
    ScheduleID    INT           NOT NULL,
    SeatID        INT           NOT NULL,
    Price         DECIMAL(12,2) NOT NULL, -- Giá tại thời điểm đặt
    Quantity      INT           NOT NULL DEFAULT(1),
    CreatedAt     DATETIME      NOT NULL DEFAULT(GETDATE()),

    CONSTRAINT FK_OrderDetail_Order
        FOREIGN KEY (OrderID) REFERENCES dbo.[Order](OrderID),
    CONSTRAINT FK_OrderDetail_Schedule
        FOREIGN KEY (ScheduleID) REFERENCES dbo.ShowSchedule(ScheduleID),
    CONSTRAINT FK_OrderDetail_Seat
        FOREIGN KEY (SeatID) REFERENCES dbo.Seat(SeatID)
);

-- Bảng Ticket (Vé thực tế - sinh sau khi thanh toán thành công)
CREATE TABLE dbo.Ticket (
    TicketID      INT IDENTITY(1,1) PRIMARY KEY,
    OrderDetailID INT           NOT NULL,
    QRCode        VARCHAR(100)  NULL,      -- Mã QR để check-in
    Status        VARCHAR(20)   NOT NULL,  -- 'Valid', 'Used', 'Cancelled', 'Expired'
    IssuedAt      DATETIME      NOT NULL DEFAULT(GETDATE()), -- Thời điểm phát hành vé
    CheckInAt     DATETIME      NULL,      -- Thời điểm quét vé
    CreatedAt     DATETIME      NOT NULL DEFAULT(GETDATE()),
    UpdatedAt     DATETIME      NULL,

    CONSTRAINT FK_Ticket_OrderDetail
        FOREIGN KEY (OrderDetailID) REFERENCES dbo.OrderDetail(OrderDetailID)
);

--Bảng feedback 
CREATE TABLE dbo.Feedback (
    FeedbackID  INT IDENTITY(1,1) PRIMARY KEY,
    UserID      INT            NOT NULL,
    ScheduleID  INT            NOT NULL,
    Rating      INT            NOT NULL,
    Comment     NVARCHAR(MAX)  NULL,
    Status      VARCHAR(20)    NOT NULL,
    CreatedAt   DATETIME       NOT NULL DEFAULT(GETDATE()),
    UpdatedAt   DATETIME       NULL,

    CONSTRAINT FK_Feedback_User
        FOREIGN KEY (UserID) REFERENCES dbo.[User](UserID),
    CONSTRAINT FK_Feedback_Schedule
        FOREIGN KEY (ScheduleID) REFERENCES dbo.ShowSchedule(ScheduleID)
);

--Bảng tin tức
CREATE TABLE dbo.News (
    NewsID     INT IDENTITY(1,1) PRIMARY KEY,
    Title      NVARCHAR(200)  NOT NULL,
    Content    NVARCHAR(MAX)  NOT NULL,
    CreatedAt  DATETIME       NOT NULL DEFAULT(GETDATE()),
    UpdatedAt  DATETIME       NULL,
    UserID     INT            NOT NULL,

    CONSTRAINT FK_News_User
        FOREIGN KEY (UserID) REFERENCES dbo.[User](UserID)
);

--Bảng tuyển dụng
CREATE TABLE dbo.Recruitment (
    JobID        INT IDENTITY(1,1) PRIMARY KEY,
    UserID       INT            NOT NULL,
    Description  NVARCHAR(MAX) NOT NULL,
    PostedAt     DATETIME      NOT NULL DEFAULT(GETDATE()),

    CONSTRAINT FK_Recruitment_User
        FOREIGN KEY (UserID) REFERENCES dbo.[User](UserID)
);

-- 1. Tạo Role ADMIN trước
INSERT INTO Role (RoleName, CreatedAt)
VALUES ('ADMIN', GETDATE());

-- 2. Tạo admin user với mật khẩu 'admin123' hash SHA2_256
INSERT INTO [User] (FullName, Email, PasswordHash, RoleID, CreatedAt)
VALUES (
    'Admin',
    'admin',
    CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', '123'), 2),
    (SELECT RoleID FROM Role WHERE RoleName='ADMIN'),
    GETDATE()
);
UPDATE [User]
SET Email = 'admin@example.com'
WHERE Email = 'admin';
UPDATE [User]
SET PasswordHash = CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', 'admin123'), 2)
WHERE Email = 'admin@example.com';

INSERT INTO Role (RoleName, CreatedAt) VALUES ('USER', GETDATE());

UPDATE [User]
SET PasswordHash = LOWER(PasswordHash)
WHERE Email = 'admin@example.com';

ALTER TABLE dbo.Artist
    ALTER COLUMN Name NVARCHAR(100) NOT NULL;

ALTER TABLE dbo.Artist
    ALTER COLUMN Role NVARCHAR(50) NULL;

ALTER TABLE dbo.Artist
    ALTER COLUMN Bio NVARCHAR(255) NULL;

ALTER TABLE dbo.Artist
    ALTER COLUMN ArtistImage NVARCHAR(500) NULL;

ALTER TABLE dbo.[Show]
    ALTER COLUMN ShowName NVARCHAR(150)  NOT NULL;

ALTER TABLE dbo.[Show]
ALTER COLUMN Description NVARCHAR(MAX);

ALTER TABLE dbo.Seat
ADD Price DECIMAL(12,2) NOT NULL DEFAULT 0;


ALTER TABLE [BookingStageDB].[dbo].[Order]
ADD CancellationRequested BIT DEFAULT 0,
    CancellationReason NVARCHAR(500);

ALTER TABLE dbo.[Order]
ADD RefundAmount DECIMAL(12,2) NOT NULL DEFAULT 0;

ALTER TABLE dbo.News
ADD Slug NVARCHAR(200) NOT NULL UNIQUE,       -- slug duy nhất
    Summary NVARCHAR(500) NULL,               -- tóm tắt
    ThumbnailUrl NVARCHAR(300) NULL,          -- ảnh thumbnail
    Status NVARCHAR(50) NOT NULL DEFAULT('Draft'), -- trạng thái
    IsDeleted BIT NOT NULL DEFAULT(0),        -- soft delete
    PublishDate DATETIME NULL;

ALTER TABLE dbo.Recruitment
ADD Title NVARCHAR(200) NOT NULL DEFAULT(''),
    Location NVARCHAR(200) NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT('Open'),
    UpdatedAt DATETIME NULL,
    IsDeleted BIT NOT NULL DEFAULT(0),
    Requirement NVARCHAR(MAX) NULL,
    Salary NVARCHAR(100) NULL;

    ALTER TABLE dbo.Recruitment
ADD Deadline DATE NULL;
ALTER TABLE dbo.Recruitment
ADD LogoUrl NVARCHAR(255) NULL;
CREATE TABLE Application (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
    CvUrl NVARCHAR(255),
    CoverLetter NVARCHAR(MAX),
    AppliedAt DATETIME DEFAULT GETDATE(),
    JobId INT NOT NULL,
    CONSTRAINT FK_Application_Recruitment FOREIGN KEY (JobId)
        REFERENCES Recruitment(JobID)
);
ALTER TABLE Application
DROP COLUMN CoverLetter;

-- Đổi tên cột JobId thành JobID
EXEC sp_rename 'Application.JobId', 'JobID', 'COLUMN';

ALTER TABLE Application
ADD status NVARCHAR(20) DEFAULT 'Pending';

CREATE TABLE dbo.Event (
    EventID         INT IDENTITY(1,1) PRIMARY KEY,
    EventName       NVARCHAR(200) NOT NULL,
    Description     NVARCHAR(MAX) NULL,
    EventType       NVARCHAR(50) NOT NULL,           -- 'MeetAndGreet', 'Workshop', 'FanMeeting', 'TalkShow'
    EventDate       DATETIME NOT NULL,
    EndDate         DATETIME NULL,                   -- Thời gian kết thúc (nếu event kéo dài nhiều giờ)
    Venue           NVARCHAR(200) NULL,              -- Địa điểm tổ chức
    Address         NVARCHAR(300) NULL,              -- Địa chỉ chi tiết
    MaxAttendees    INT NOT NULL DEFAULT 0,          -- Số người tham gia tối đa
    CurrentAttendees INT NOT NULL DEFAULT 0,         -- Số người đã đăng ký
    Price           DECIMAL(12,2) NOT NULL DEFAULT 0, -- Phí tham gia (0 = miễn phí)
    Status          NVARCHAR(20) NOT NULL DEFAULT 'Upcoming', -- 'Upcoming', 'Ongoing', 'Completed', 'Cancelled'
    ThumbnailUrl    NVARCHAR(500) NULL,              -- Ảnh thumbnail
    BannerUrl       NVARCHAR(500) NULL,              -- Ảnh banner lớn
    ArtistIDs       NVARCHAR(200) NULL,              -- Lưu danh sách ID nghệ sĩ phân cách bằng dấu phẩy (VD: "1,3,5")
    ArtistNames     NVARCHAR(500) NULL,              -- Tên nghệ sĩ để hiển thị nhanh (không cần join)
    HostedBy        NVARCHAR(100) NULL,              -- Người/Tổ chức đứng ra tổ chức
    ContactInfo     NVARCHAR(200) NULL,              -- Thông tin liên hệ
    IsPublished     BIT NOT NULL DEFAULT 0,          -- Đã công khai chưa
    AllowRegistration BIT NOT NULL DEFAULT 1,       -- Cho phép đăng ký không
    RegistrationDeadline DATETIME NULL,             -- Hạn chót đăng ký
    Requirements    NVARCHAR(500) NULL,              -- Yêu cầu tham gia (nếu có)
    CreatedAt       DATETIME NOT NULL DEFAULT(GETDATE()),
    UpdatedAt       DATETIME NULL,
    CreatedBy       INT NULL,                        -- UserID của người tạo
    
    CONSTRAINT FK_Event_CreatedBy 
        FOREIGN KEY (CreatedBy) REFERENCES dbo.[User](UserID)
);

CREATE TABLE dbo.EventRegistration (
    RegistrationID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    EventID INT NOT NULL,
    RegistrationDate DATETIME NOT NULL DEFAULT GETDATE(),
    Status NVARCHAR(20) NOT NULL DEFAULT 'Confirmed', -- 'Confirmed', 'Cancelled', 'CheckedIn'
    
    CONSTRAINT FK_EventRegistration_User 
        FOREIGN KEY (UserID) REFERENCES dbo.[User](UserID) ON DELETE CASCADE,
    
    CONSTRAINT FK_EventRegistration_Event 
        FOREIGN KEY (EventID) REFERENCES dbo.Event(EventID) ON DELETE CASCADE,
    
    CONSTRAINT UQ_User_Event 
        UNIQUE(UserID, EventID) -- 1 user chỉ đăng ký 1 event 1 lần
);

-- Tạo index để tăng tốc query
CREATE INDEX IX_EventRegistration_UserID ON dbo.EventRegistration(UserID);
CREATE INDEX IX_EventRegistration_EventID ON dbo.EventRegistration(EventID);
CREATE INDEX IX_EventRegistration_Status ON dbo.EventRegistration(Status);

-- Thêm columns vào bảng Ticket
ALTER TABLE Ticket ADD DeletedAt DATETIME NULL;
ALTER TABLE Ticket ADD DeletedBy NVARCHAR(100) NULL;
ALTER TABLE Ticket ADD DeleteReason NVARCHAR(500) NULL;

-- Kiểm tra và thêm cột SeatChangeRequested
IF NOT EXISTS (SELECT * FROM sys.columns 
               WHERE object_id = OBJECT_ID(N'[dbo].[Order]') 
               AND name = 'SeatChangeRequested')
BEGIN
    ALTER TABLE [dbo].[Order]
    ADD SeatChangeRequested BIT DEFAULT 0;
    PRINT 'Added column: SeatChangeRequested';
END
ELSE
BEGIN
    PRINT 'Column SeatChangeRequested already exists';
END
GO

-- Kiểm tra và thêm cột SeatChangeReason
IF NOT EXISTS (SELECT * FROM sys.columns 
               WHERE object_id = OBJECT_ID(N'[dbo].[Order]') 
               AND name = 'SeatChangeReason')
BEGIN
    ALTER TABLE [dbo].[Order]
    ADD SeatChangeReason NVARCHAR(500) NULL;
    PRINT 'Added column: SeatChangeReason';
END
ELSE
BEGIN
    PRINT 'Column SeatChangeReason already exists';
END
GO

-- Kiểm tra và thêm cột SeatChangeStatus
IF NOT EXISTS (SELECT * FROM sys.columns 
               WHERE object_id = OBJECT_ID(N'[dbo].[Order]') 
               AND name = 'SeatChangeStatus')
BEGIN
    ALTER TABLE [dbo].[Order]
    ADD SeatChangeStatus NVARCHAR(20) NULL;
    PRINT 'Added column: SeatChangeStatus';
END
ELSE
BEGIN
    PRINT 'Column SeatChangeStatus already exists';
END
GO

-- Kiểm tra và thêm cột AdminNote
IF NOT EXISTS (SELECT * FROM sys.columns 
               WHERE object_id = OBJECT_ID(N'[dbo].[Order]') 
               AND name = 'AdminNote')
BEGIN
    ALTER TABLE [dbo].[Order]
    ADD AdminNote NVARCHAR(500) NULL;
    PRINT 'Added column: AdminNote';
END
ELSE
BEGIN
    PRINT 'Column AdminNote already exists';
END
GO

-- Hiển thị kết quả
SELECT 
    c.name AS ColumnName,
    t.name AS DataType,
    c.max_length AS MaxLength,
    c.is_nullable AS IsNullable
FROM sys.columns c
INNER JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID(N'[dbo].[Order]')
AND c.name IN ('SeatChangeRequested', 'SeatChangeReason', 'SeatChangeStatus', 'AdminNote')
ORDER BY c.column_id;
GO
PRINT 'Update completed successfully!';

 USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 0) Đảm bảo Role ADMIN/USER tồn tại
    ------------------------------------------------------------
    IF NOT EXISTS (SELECT 1 FROM dbo.Role WHERE RoleName='ADMIN')
        INSERT INTO dbo.Role(RoleName, CreatedAt) VALUES ('ADMIN', GETDATE());

    IF NOT EXISTS (SELECT 1 FROM dbo.Role WHERE RoleName='USER')
        INSERT INTO dbo.Role(RoleName, CreatedAt) VALUES ('USER', GETDATE());

    ------------------------------------------------------------
    -- 1) Seed 10 Promotion (đúng như bạn dán, chống trùng Code)
    ------------------------------------------------------------
    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='WELCOME2025')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Chào mừng thành viên mới','WELCOME2025','Percentage',15.00,100000.00,50000.00,'2025-01-01 00:00:00','2025-12-31 23:59:59','ACTIVE',NULL,1);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='SAVE100K')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Giảm 100K cho đơn từ 500K','SAVE100K','Fixed',100000.00,500000.00,NULL,'2025-01-01 00:00:00','2025-06-30 23:59:59','ACTIVE',500,3);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='WEEKEND30')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Flash Sale Cuối Tuần','WEEKEND30','Percentage',30.00,200000.00,150000.00,'2025-01-10 00:00:00','2025-01-12 23:59:59','ACTIVE',200,1);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='TET2025')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Tết Nguyên Đán 2025','TET2025','Percentage',25.00,300000.00,200000.00,'2025-01-25 00:00:00','2025-02-05 23:59:59','ACTIVE',1000,2);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='BDAY5YEARS')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Sinh nhật 5 năm - Giảm 200K','BDAY5YEARS','Fixed',200000.00,800000.00,NULL,'2025-03-01 00:00:00','2025-03-15 23:59:59','ACTIVE',300,1);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='BULK20')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Mua nhiều giảm sâu','BULK20','Percentage',20.00,1000000.00,300000.00,'2025-01-01 00:00:00','2025-12-31 23:59:59','ACTIVE',NULL,NULL);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='MIDWEEK10')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Ưu đãi giữa tuần','MIDWEEK10','Percentage',10.00,150000.00,50000.00,'2025-01-13 00:00:00','2025-03-31 23:59:59','ACTIVE',NULL,5);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='VALENTINE14')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Valentine - Yêu là giảm giá','VALENTINE14','Fixed',140000.00,400000.00,NULL,'2025-02-10 00:00:00','2025-02-14 23:59:59','ACTIVE',500,2);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='STUDENT15')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Ưu đãi sinh viên','STUDENT15','Percentage',15.00,100000.00,80000.00,'2025-01-01 00:00:00','2025-12-31 23:59:59','ACTIVE',NULL,NULL);

    IF NOT EXISTS (SELECT 1 FROM dbo.Promotion WHERE Code='EXPIRED2024')
    INSERT INTO dbo.Promotion (Name, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount, StartDate, EndDate, Status, MaxUsage, MaxUsagePerUser)
    VALUES (N'Khuyến mãi đã hết hạn','EXPIRED2024','Percentage',50.00,200000.00,100000.00,'2024-12-01 00:00:00','2024-12-31 23:59:59','INACTIVE',100,1);

    ------------------------------------------------------------
    -- 2) Tạo user mẫu (nếu thiếu)
    ------------------------------------------------------------
    DECLARE @userRoleId INT = (SELECT TOP 1 RoleID FROM dbo.Role WHERE RoleName='USER');

    IF (SELECT COUNT(*) FROM dbo.[User] WHERE RoleID=@userRoleId) < 5
    BEGIN
        ;WITH src AS (
            SELECT * FROM (VALUES
                (N'User One', 'user1@example.com', 'user123'),
                (N'User Two', 'user2@example.com', 'user123'),
                (N'User Three', 'user3@example.com', 'user123'),
                (N'User Four', 'user4@example.com', 'user123'),
                (N'User Five', 'user5@example.com', 'user123')
            ) v(FullName, Email, RawPass)
        )
        INSERT INTO dbo.[User](FullName, Email, PasswordHash, RoleID, CreatedAt)
        SELECT s.FullName, s.Email,
               LOWER(CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', s.RawPass), 2)),
               @userRoleId, GETDATE()
        FROM src s
        WHERE NOT EXISTS (SELECT 1 FROM dbo.[User] u WHERE u.Email = s.Email);
    END

    ------------------------------------------------------------
    -- 2.5) Check ghế đã có (script này KHÔNG tạo ghế)
    ------------------------------------------------------------
    IF NOT EXISTS (SELECT 1 FROM dbo.Seat)
    BEGIN
        THROW 50001, 'Seat table is empty. Please bulk create seats first.', 1;
    END

    ------------------------------------------------------------
    -- 3) Tạo 20 Show + ảnh trong /assets/images/show/ (chống trùng)
    ------------------------------------------------------------
    DECLARE @Shows TABLE(ShowID INT PRIMARY KEY, DurationMinutes INT);

    ;WITH src AS (
        SELECT * FROM (VALUES
            (N'Anh Trai Say Ai',             N'/assets/images/show/ANH_TRAI_SAY_AI.jpg',               110),
            (N'Bong Dan Ong',                N'/assets/images/show/BONG_DAN_ONG.jpg',                  105),
            (N'Chuyen 2 Chang',              N'/assets/images/show/CHUYEN_2_CHANG.jpg',                95),
            (N'Chuyen Ay La Chuyen Nho',     N'/assets/images/show/CHUYEN_AY_LA_CHUYEN_NHO.jpg',      120),
            (N'Chuyen Cu Minh Bo Qua',       N'/assets/images/show/CHUYEN_CU_MINH_BO_QUA.jpg',        100),
            (N'Chuyen Tinh Bangkok',         N'/assets/images/show/CHUYEN_TINH_BANGKOK.jpg',          115),
            (N'Dai Nao Thanh Bombay',        N'/assets/images/show/DAI_NAO_THANH_BOMBAY.jpg',         130),
            (N'Dien Thoai Nua Dem',          N'/assets/images/show/DIEN_THOAI_NUA_DEM.jpg',           90),
            (N'Duyen Ma Tinh Nguoi',         N'/assets/images/show/DUYEN_MA_TINH_NGUOI.jpg',          105),
            (N'Escape Room Can Nha Ma Quai', N'/assets/images/show/ESCAPE_ROOM_CAN_NHA_MA_QUAI.jpg',  125),
            (N'Hon Ma Co Dao Hat',           N'/assets/images/show/HON_MA_CO_DAO_HAT.jpg',            100),
            (N'Hot Go Noi Loan',             N'/assets/images/show/HOT_GO_NOI_LOAN.jpg',              110),
            (N'Huyet Oan',                   N'/assets/images/show/HUYET_OAN.jpg',                    95),
            (N'Ky Nghi Kinh Hoang',          N'/assets/images/show/KY_NGHI_KINH_HOANG.jpg',           120),
            (N'Lo Vo Tieu Lam',              N'/assets/images/show/LO_VO_TIEU_LAM.jpg',               100),
            (N'Ngay Hoi Cai Bang',           N'/assets/images/show/NGAY_HOI_CAI_BANG.jpg',            90),
            (N'Nghiep Quat',                 N'/assets/images/show/NGHIEP_QUAT.jpg',                  105),
            (N'Ngoi Lang Ma',                N'/assets/images/show/NGOI_LANG_MA.jpg',                 115),
            (N'Nguoc Gio',                   N'/assets/images/show/NGUOC_GIO.jpg',                    110),
            (N'Ong Gia Doan Lo To',          N'/assets/images/show/ONG_GIA_DOAN_LO_TO.jpg',           95)
        ) v(ShowName, ShowImage, DurationMinutes)
    ),
    ins AS (
        SELECT s.*
        FROM src s
        WHERE NOT EXISTS (SELECT 1 FROM dbo.[Show] sh WHERE sh.ShowName = s.ShowName)
    )
    INSERT INTO dbo.[Show](ShowName, Description, DurationMinutes, Status, ShowImage, CreatedAt)
    OUTPUT inserted.ShowID, inserted.DurationMinutes INTO @Shows(ShowID, DurationMinutes)
    SELECT
        i.ShowName,
        CONCAT(N'Show demo: ', i.ShowName),
        i.DurationMinutes,
        'Active',
        i.ShowImage,
        DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 60, GETDATE())
    FROM ins i;

    INSERT INTO @Shows(ShowID, DurationMinutes)
    SELECT sh.ShowID, sh.DurationMinutes
    FROM dbo.[Show] sh
    WHERE sh.ShowName IN (
        N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
        N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
        N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
        N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
    )
    AND NOT EXISTS (SELECT 1 FROM @Shows x WHERE x.ShowID = sh.ShowID);

    ------------------------------------------------------------
    -- 4) Tạo ShowSchedule trong 90 ngày đổ lại (mỗi show 3 suất)
    ------------------------------------------------------------
    DECLARE @Schedules TABLE(ScheduleID INT PRIMARY KEY, ShowID INT, ShowTime DATETIME);

    ;WITH x AS (
        SELECT sh.ShowID, v.k
        FROM @Shows sh
        CROSS JOIN (VALUES (0),(1),(2)) v(k)
    ),
    gen AS (
        SELECT
            x.ShowID,
            DATEADD(MINUTE,
                (18 * 60) + CASE x.k WHEN 0 THEN 0 WHEN 1 THEN 120 ELSE 210 END,
                CONVERT(DATETIME,
                    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 90), CONVERT(DATE, GETDATE()))
                )
            ) AS ShowTime
        FROM x
    )
    INSERT INTO dbo.ShowSchedule(ShowID, ShowTime, Status, CreatedAt)
    OUTPUT inserted.ScheduleID, inserted.ShowID, inserted.ShowTime INTO @Schedules(ScheduleID, ShowID, ShowTime)
    SELECT g.ShowID, g.ShowTime, 'Completed', GETDATE()
    FROM gen g
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo.ShowSchedule ss
        WHERE ss.ShowID = g.ShowID AND ss.ShowTime = g.ShowTime
    );

    INSERT INTO @Schedules(ScheduleID, ShowID, ShowTime)
    SELECT ss.ScheduleID, ss.ShowID, ss.ShowTime
    FROM dbo.ShowSchedule ss
    WHERE ss.ShowID IN (SELECT ShowID FROM @Shows)
      AND ss.ShowTime >= DATEADD(DAY, -90, GETDATE())
      AND NOT EXISTS (SELECT 1 FROM @Schedules x WHERE x.ScheduleID = ss.ScheduleID);

    ------------------------------------------------------------
    -- 5) Order/Ticket chỉ cho schedule trong 60 ngày đổ lại
    ------------------------------------------------------------
    DECLARE @NOW DATETIME = GETDATE();
    DECLARE @CUT60 DATETIME = DATEADD(DAY, -60, @NOW);

    -- 5.1) dọn order dính schedule cũ hơn 60 ngày (để đúng rule test)
    DECLARE @OldOrderDetail TABLE(OrderDetailID INT PRIMARY KEY, OrderID INT);
    DECLARE @OldOrders TABLE(OrderID INT PRIMARY KEY);

    INSERT INTO @OldOrderDetail(OrderDetailID, OrderID)
    SELECT od.OrderDetailID, od.OrderID
    FROM dbo.OrderDetail od
    JOIN dbo.ShowSchedule ss ON ss.ScheduleID = od.ScheduleID
    WHERE ss.ShowTime < @CUT60;

    INSERT INTO @OldOrders(OrderID)
    SELECT DISTINCT OrderID FROM @OldOrderDetail;

    DELETE t
    FROM dbo.Ticket t
    JOIN @OldOrderDetail x ON x.OrderDetailID = t.OrderDetailID;

    DELETE od
    FROM dbo.OrderDetail od
    JOIN @OldOrders o ON o.OrderID = od.OrderID;

    DELETE o
    FROM dbo.[Order] o
    JOIN @OldOrders x ON x.OrderID = o.OrderID;

    -- 5.2) Pool Users
    DECLARE @Users TABLE(UserID INT PRIMARY KEY);
    INSERT INTO @Users(UserID)
    SELECT TOP (50) UserID FROM dbo.[User] WHERE RoleID=@userRoleId ORDER BY NEWID();

    -- 5.3) Pool schedules trong 60 ngày
    DECLARE @Sched60 TABLE(ScheduleID INT PRIMARY KEY);
    INSERT INTO @Sched60(ScheduleID)
    SELECT ScheduleID FROM @Schedules WHERE ShowTime >= @CUT60;

    IF NOT EXISTS (SELECT 1 FROM @Sched60)
    BEGIN
        INSERT INTO @Sched60(ScheduleID)
        SELECT TOP (200) ss.ScheduleID
        FROM dbo.ShowSchedule ss
        WHERE ss.ShowID IN (SELECT ShowID FROM @Shows)
          AND ss.ShowTime >= @CUT60
        ORDER BY NEWID();
    END

    -- 5.4) Pool Seats (dùng giá đã bulk: VIP=500000, NORMAL=350000)
    DECLARE @Seats TABLE(SeatID INT PRIMARY KEY, Price DECIMAL(12,2));
    INSERT INTO @Seats(SeatID, Price)
    SELECT TOP (400) SeatID, Price
    FROM dbo.Seat
    WHERE IsActive = 1 AND Price > 0
    ORDER BY NEWID();

    -- 5.5) Pool promotion ACTIVE
    DECLARE @Promo TABLE(
        PromotionID INT PRIMARY KEY,
        Code VARCHAR(50),
        DiscountType VARCHAR(20),
        DiscountValue DECIMAL(12,2),
        MinOrderAmount DECIMAL(12,2),
        MaxDiscount DECIMAL(12,2)
    );

    INSERT INTO @Promo
    SELECT PromotionID, Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscount
    FROM dbo.Promotion
    WHERE Status='ACTIVE';

    -- 5.6) tạo seed
    DECLARE @CreateCount INT = 50;
    DECLARE @ApplyPromoCount INT = 18;

    DECLARE @OrderSeed TABLE(
        RowNum INT PRIMARY KEY,
        UserID INT,
        ScheduleID INT,
        SeatID INT,
        BasePrice DECIMAL(12,2),
        PromotionID INT NULL,
        PromotionCode VARCHAR(50) NULL,
        DiscountAmount DECIMAL(12,2) NOT NULL
    );

    ;WITH picks AS (
        SELECT TOP (@CreateCount)
            ROW_NUMBER() OVER (ORDER BY NEWID()) AS rn,
            (SELECT TOP 1 UserID FROM @Users ORDER BY NEWID()) AS UserID,
            (SELECT TOP 1 ScheduleID FROM @Sched60 ORDER BY NEWID()) AS ScheduleID,
            (SELECT TOP 1 SeatID FROM @Seats ORDER BY NEWID()) AS SeatID
        FROM sys.all_objects
    )
    INSERT INTO @OrderSeed(RowNum, UserID, ScheduleID, SeatID, BasePrice, PromotionID, PromotionCode, DiscountAmount)
    SELECT
        p.rn,
        p.UserID,
        p.ScheduleID,
        p.SeatID,
        s.Price,
        NULL, NULL, 0
    FROM picks p
    JOIN @Seats s ON s.SeatID = p.SeatID;

    -- gán promo cho một số order
    ;WITH promoPick AS (
        SELECT TOP (@ApplyPromoCount) RowNum FROM @OrderSeed ORDER BY NEWID()
    ),
    promoMap AS (
        SELECT pp.RowNum, pr.PromotionID, pr.Code, pr.DiscountType, pr.DiscountValue, pr.MinOrderAmount, pr.MaxDiscount
        FROM promoPick pp
        CROSS APPLY (SELECT TOP 1 * FROM @Promo ORDER BY NEWID()) pr
    )
    UPDATE o
    SET
        o.PromotionID = pm.PromotionID,
        o.PromotionCode = pm.Code,
        o.DiscountAmount =
            CASE
                WHEN o.BasePrice < ISNULL(pm.MinOrderAmount, 0) THEN 0
                WHEN pm.DiscountType = 'Fixed' THEN
                    CASE WHEN pm.DiscountValue > o.BasePrice THEN o.BasePrice ELSE pm.DiscountValue END
                WHEN pm.DiscountType = 'Percentage' THEN
                    CASE
                        WHEN pm.MaxDiscount IS NULL THEN ROUND(o.BasePrice * pm.DiscountValue / 100.0, 0)
                        ELSE
                            CASE
                                WHEN (o.BasePrice * pm.DiscountValue / 100.0) > pm.MaxDiscount THEN pm.MaxDiscount
                                ELSE ROUND(o.BasePrice * pm.DiscountValue / 100.0, 0)
                            END
                    END
                ELSE 0
            END
    FROM @OrderSeed o
    JOIN promoMap pm ON pm.RowNum = o.RowNum;

    -- nếu không đạt MinOrderAmount -> bỏ promo
    UPDATE o
    SET PromotionID = NULL, PromotionCode = NULL, DiscountAmount = 0
    FROM @OrderSeed o
    JOIN dbo.Promotion p ON p.PromotionID = o.PromotionID
    WHERE o.BasePrice < ISNULL(p.MinOrderAmount, 0);

    -- Insert Order -> OrderDetail -> Ticket
    DECLARE @InsertedOrders TABLE(RowNum INT PRIMARY KEY, OrderID INT);

    MERGE dbo.[Order] AS tgt
    USING (
        SELECT
            RowNum, UserID, PromotionID,
            BasePrice AS TotalAmount,
            DiscountAmount,
            (BasePrice - DiscountAmount) AS FinalAmount,
            PromotionCode
        FROM @OrderSeed
    ) AS src
    ON 1 = 0
    WHEN NOT MATCHED THEN
        INSERT (
            UserID, PromotionID,
            TotalAmount, DiscountAmount, FinalAmount, PromotionCode,
            PaymentMethod, PaymentStatus, TransactionCode, PaidAt,
            Status, CreatedAt, UpdatedAt,
            CancellationRequested, CancellationReason, RefundAmount,
            ShowCancelledRefund, ShowCancelledAt, ShowCancelledReason
        )
        VALUES (
            src.UserID, src.PromotionID,
            src.TotalAmount, src.DiscountAmount, src.FinalAmount, src.PromotionCode,
            'VNPay',
            'CONFIRM',
            CONCAT('TXN-', REPLACE(CONVERT(VARCHAR(36), NEWID()), '-', '')),
            DATEADD(MINUTE, -ABS(CHECKSUM(NEWID())) % 10000, @NOW),
            'PENDING',
            @NOW,
            NULL,
            0, NULL, 0,
            NULL, NULL, NULL
        )
    OUTPUT src.RowNum, inserted.OrderID
    INTO @InsertedOrders(RowNum, OrderID);

    INSERT INTO dbo.OrderDetail(OrderID, ScheduleID, SeatID, Price, Quantity, CreatedAt)
    SELECT
        io.OrderID,
        s.ScheduleID,
        s.SeatID,
        s.BasePrice,
        1,
        @NOW
    FROM @OrderSeed s
    JOIN @InsertedOrders io ON io.RowNum = s.RowNum;

    INSERT INTO dbo.Ticket(OrderDetailID, QRCode, Status, IssuedAt, CheckInAt, CreatedAt, UpdatedAt)
    SELECT
        od.OrderDetailID,
        CONCAT('QR-', od.OrderDetailID, '-', LEFT(REPLACE(CONVERT(VARCHAR(36), NEWID()), '-', ''), 12)),
        'Valid',
        @NOW,
        NULL,
        @NOW,
        NULL
    FROM dbo.OrderDetail od
    WHERE od.CreatedAt = @NOW;

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH
GO

------------------------------------------------------------
-- 6) CHECK nhanh
------------------------------------------------------------
DECLARE @CUT60 DATETIME = DATEADD(DAY, -60, GETDATE());
DECLARE @CUT90 DATETIME = DATEADD(DAY, -90, GETDATE());

SELECT COUNT(*) AS ScheduleLast90Days
FROM dbo.ShowSchedule
WHERE ShowTime >= @CUT90;

SELECT COUNT(*) AS OrdersOlderThan60Days
FROM dbo.[Order] o
JOIN dbo.OrderDetail od ON od.OrderID = o.OrderID
JOIN dbo.ShowSchedule ss ON ss.ScheduleID = od.ScheduleID
WHERE ss.ShowTime < @CUT60;

SELECT TOP 10
    o.OrderID, o.PromotionCode, o.TotalAmount, o.DiscountAmount, o.FinalAmount,
    o.PaymentStatus, o.Status
FROM dbo.[Order] o
ORDER BY o.OrderID DESC;

SELECT SeatType, COUNT(*) AS Cnt, MIN(Price) AS MinPrice, MAX(Price) AS MaxPrice
FROM dbo.Seat
GROUP BY SeatType;
GO


USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- A) UPDATE description cho 20 show (bỏ "Show demo")
    ------------------------------------------------------------
    ;WITH show_src AS (
        SELECT * FROM (VALUES
            (N'Anh Trai Say Ai',             N'Một đêm hài kịch – đời thường – bất ngờ, nơi mỗi lựa chọn đều kéo theo một cú “quay xe”.'),
            (N'Bong Dan Ong',                N'Vở diễn tâm lý nhiều tầng lớp, kể về nỗi sợ, bản ngã và những bí mật bị chôn giấu.'),
            (N'Chuyen 2 Chang',              N'Chuyện tình – tình bạn với nhịp kể trẻ trung, dí dỏm nhưng vẫn đầy cảm xúc.'),
            (N'Chuyen Ay La Chuyen Nho',     N'Những chuyện nhỏ gom lại thành một hành trình lớn: chữa lành, tha thứ và trưởng thành.'),
            (N'Chuyen Cu Minh Bo Qua',       N'Một câu chuyện về buông bỏ và bắt đầu lại – nhẹ nhàng mà thấm.'),
            (N'Chuyen Tinh Bangkok',         N'Không khí rực rỡ, lãng mạn và hài hước, đưa bạn “du lịch” cảm xúc ngay tại sân khấu.'),
            (N'Dai Nao Thanh Bombay',        N'Kịch tính – sôi động – nhiều mảng miếng, với những tình huống “điên” đúng nghĩa.'),
            (N'Dien Thoai Nua Dem',          N'Một cuộc gọi lúc nửa đêm có thể thay đổi tất cả… hồi hộp đến phút cuối.'),
            (N'Duyen Ma Tinh Nguoi',         N'Hài duyên dáng pha chút huyền bí, khi cái “duyên” không đến từ thế giới này.'),
            (N'Escape Room Can Nha Ma Quai', N'Chạy trốn hay đối mặt? Một trò chơi sinh tồn trong căn nhà kỳ quái đầy bẫy.'),
            (N'Hon Ma Co Dao Hat',           N'Âm nhạc – bi kịch – hài hước đan xen, câu chuyện về lời hứa và tiếng hát còn dang dở.'),
            (N'Hot Go Noi Loan',             N'Nhiệt, nhanh và “bốc”: những mâu thuẫn bùng nổ từ điều tưởng như nhỏ nhất.'),
            (N'Huyet Oan',                   N'Bí ẩn – uẩn khúc – nhân quả. Mỗi manh mối dẫn đến một sự thật đau lòng.'),
            (N'Ky Nghi Kinh Hoang',          N'Kỳ nghỉ tưởng bình yên hóa ác mộng. Những bí mật lần lượt lộ diện.'),
            (N'Lo Vo Tieu Lam',              N'Hài tình huống cực mạnh: từ đổ vỡ đến hàn gắn, mọi thứ đều có cái giá của nó.'),
            (N'Ngay Hoi Cai Bang',           N'Một ngày hội náo nhiệt, nơi ai cũng phải “diễn” để giữ thể diện – và rồi vỡ òa.'),
            (N'Nghiep Quat',                 N'Không chỉ là chuyện ma. Đây là câu chuyện về nghiệp – và con người trước sự thật.'),
            (N'Ngoi Lang Ma',                N'Ngôi làng tưởng bỏ hoang, nhưng lại có người đang dõi theo… lạnh gáy từng cảnh.'),
            (N'Nguoc Gio',                   N'Một hành trình ngược dòng số phận: quyết định nhỏ tạo nên thay đổi lớn.'),
            (N'Ong Gia Doan Lo To',          N'Hài – ấm áp – giàu năng lượng: câu chuyện về gia đình, giấc mơ và sân khấu.')
        ) v(ShowName, NewDescription)
    )
    UPDATE sh
    SET sh.Description = s.NewDescription
    FROM dbo.[Show] sh
    JOIN show_src s ON s.ShowName = sh.ShowName;

    ------------------------------------------------------------
    -- B) Seed Artist (Diễn viên + Đạo diễn) + ArtistImage dùng "/"
    --    (chống trùng theo (Name, Role))
    ------------------------------------------------------------
    DECLARE @ArtistSrc TABLE(
        [Name] NVARCHAR(100) NOT NULL,
        [Role] NVARCHAR(50)  NOT NULL,
        Bio NVARCHAR(255) NULL,
        ArtistImage NVARCHAR(500) NULL
    );

    -- ===== Directors =====
    INSERT INTO @ArtistSrc([Name],[Role],Bio,ArtistImage) VALUES
    (N'Hữu Đăng',   N'Đạo diễn', N'Đạo diễn sân khấu, chú trọng nhịp diễn và cảm xúc nhân vật.', N'/assets/images/artist/huu-dang32303.jpg'),
    (N'Kha Như',    N'Đạo diễn', N'Đạo diễn – biên tập dàn dựng, mạnh về hài tình huống.',       N'/assets/images/artist/kha-nhu23202.jpg'),
    (N'Minh Dự',    N'Đạo diễn', N'Đạo diễn trẻ, phong cách hiện đại, tiết tấu nhanh.',          N'/assets/images/artist/minh-du23312.jpg'),
    (N'Tiến Luật',  N'Đạo diễn', N'Đạo diễn – diễn viên, cân bằng hài và tâm lý.',               N'/assets/images/artist/tien-luat00231.jpg'),
    (N'Phương Lan', N'Đạo diễn', N'Đạo diễn dàn dựng sân khấu, tập trung tương tác khán giả.',   N'/assets/images/artist/phuong-lan03332.jpg'),
    (N'Quang Tuấn', N'Đạo diễn', N'Đạo diễn kịch tâm lý – kinh dị, tạo không khí tốt.',          N'/assets/images/artist/quang-tuan02230.jpg');

    -- ===== Actors =====
    INSERT INTO @ArtistSrc([Name],[Role],Bio,ArtistImage) VALUES
    (N'Anh Đức',         N'Diễn viên', N'Diễn viên hài – duyên dáng, biến hóa đa dạng.',         N'/assets/images/artist/anh-duc01313.jpg'),
    (N'Diệu Nhi',        N'Diễn viên', N'Diễn viên giàu năng lượng, biểu cảm tốt.',              N'/assets/images/artist/dieu-nhi31010.jpg'),
    (N'Puka',            N'Diễn viên', N'Diễn viên hài, duyên sân khấu, tương tác khán giả.',    N'/assets/images/artist/puka21010.jpg'),
    (N'Thu Trang',       N'Diễn viên', N'Diễn viên – nhà sản xuất, mạnh về tâm lý & hài.',       N'/assets/images/artist/thu-trang31030.jpg'),
    (N'Thuận Nguyễn',    N'Diễn viên', N'Diễn viên trẻ, phong thái hiện đại.',                   N'/assets/images/artist/thuan-nguyen31012.jpg'),
    (N'Hồng Trang',      N'Diễn viên', N'Diễn viên kịch nói, đài từ rõ và chắc.',                N'/assets/images/artist/hong-trang20021.jpg'),
    (N'Ngọc Hương',      N'Diễn viên', N'Diễn viên sân khấu, giàu cảm xúc.',                     N'/assets/images/artist/ngoc-huong03010.jpg'),
    (N'Duy Nam',         N'Diễn viên', N'Diễn viên hài, nhịp tung hứng tốt.',                    N'/assets/images/artist/duy-nam11001.jpg'),
    (N'Phúc Zelo',       N'Diễn viên', N'Diễn viên trẻ, hoạt bát, hợp tuyến hài.',               N'/assets/images/artist/phuc-zelo00313.jpg'),
    (N'Gia Bảo',         N'Diễn viên', N'Diễn viên dày dạn, xử lý sân khấu tốt.',                N'/assets/images/artist/gia-bao01312.jpg'),
    (N'Tiểu Bảo Quốc',   N'Diễn viên', N'Diễn viên hài, duyên ngầm, mảng miếng chắc.',           N'/assets/images/artist/tieu-bao-quoc10313.jpg'),
    (N'Uyên Nhi',        N'Diễn viên', N'Diễn viên trẻ, phù hợp vai diễn năng động.',            N'/assets/images/artist/uyen-nhi32213.jpg');

    -- Upsert Artists
    INSERT INTO dbo.Artist([Name],[Role],Bio,ArtistImage)
    SELECT s.[Name], s.[Role], s.Bio, s.ArtistImage
    FROM @ArtistSrc s
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo.Artist a
        WHERE a.[Name] = s.[Name] AND ISNULL(a.[Role],N'') = ISNULL(s.[Role],N'')
    );

    ------------------------------------------------------------
    -- C) Gán Artist vào Show (mỗi show: 1 đạo diễn + 3 diễn viên)
    --    (random, chống trùng)
    ------------------------------------------------------------
    DECLARE @ShowList TABLE(ShowID INT PRIMARY KEY);
    INSERT INTO @ShowList(ShowID)
    SELECT sh.ShowID
    FROM dbo.[Show] sh
    WHERE sh.ShowName IN (
        N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
        N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
        N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
        N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
    );

    -- Pool directors/actors từ Artist vừa seed
    DECLARE @Directors TABLE(ArtistID INT PRIMARY KEY);
    INSERT INTO @Directors(ArtistID)
    SELECT a.ArtistID
    FROM dbo.Artist a
    WHERE a.[Role] = N'Đạo diễn'
      AND a.[Name] IN (SELECT [Name] FROM @ArtistSrc WHERE [Role]=N'Đạo diễn');

    DECLARE @Actors TABLE(ArtistID INT PRIMARY KEY);
    INSERT INTO @Actors(ArtistID)
    SELECT a.ArtistID
    FROM dbo.Artist a
    WHERE a.[Role] = N'Diễn viên'
      AND a.[Name] IN (SELECT [Name] FROM @ArtistSrc WHERE [Role]=N'Diễn viên');

    -- 1 director / show
    INSERT INTO dbo.ShowArtist(ShowID, ArtistID)
    SELECT s.ShowID, d.ArtistID
    FROM @ShowList s
    CROSS APPLY (SELECT TOP 1 ArtistID FROM @Directors ORDER BY NEWID()) d
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo.ShowArtist sa WHERE sa.ShowID = s.ShowID AND sa.ArtistID = d.ArtistID
    );

    -- 3 actors / show
    ;WITH pick AS (
        SELECT s.ShowID, a.ArtistID,
               ROW_NUMBER() OVER (PARTITION BY s.ShowID ORDER BY NEWID()) AS rn
        FROM @ShowList s
        CROSS JOIN @Actors a
    )
    INSERT INTO dbo.ShowArtist(ShowID, ArtistID)
    SELECT p.ShowID, p.ArtistID
    FROM pick p
    WHERE p.rn <= 3
      AND NOT EXISTS (
        SELECT 1 FROM dbo.ShowArtist sa WHERE sa.ShowID = p.ShowID AND sa.ArtistID = p.ArtistID
      );

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH
GO

------------------------------------------------------------
-- D) CHECK nhanh
------------------------------------------------------------
SELECT TOP 20 ArtistID, [Name], [Role], ArtistImage
FROM dbo.Artist
ORDER BY ArtistID DESC;

SELECT TOP 50 sh.ShowName, a.[Name] AS ArtistName, a.[Role] AS ArtistRole
FROM dbo.ShowArtist sa
JOIN dbo.[Show] sh ON sh.ShowID = sa.ShowID
JOIN dbo.Artist a ON a.ArtistID = sa.ArtistID
WHERE sh.ShowName IN (
    N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
    N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
    N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
    N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
)
ORDER BY sh.ShowName, a.[Role] DESC;
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 1) Danh sách 20 show mục tiêu
    ------------------------------------------------------------
    DECLARE @ShowList TABLE(ShowID INT PRIMARY KEY);

    INSERT INTO @ShowList(ShowID)
    SELECT sh.ShowID
    FROM dbo.[Show] sh
    WHERE sh.ShowName IN (
        N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
        N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
        N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
        N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
    );

    ------------------------------------------------------------
    -- 2) Pool Directors / Actors
    ------------------------------------------------------------
    DECLARE @Directors TABLE(ArtistID INT PRIMARY KEY);
    INSERT INTO @Directors(ArtistID)
    SELECT a.ArtistID
    FROM dbo.Artist a
    WHERE a.[Role] = N'Đạo diễn';

    DECLARE @Actors TABLE(ArtistID INT PRIMARY KEY);
    INSERT INTO @Actors(ArtistID)
    SELECT a.ArtistID
    FROM dbo.Artist a
    WHERE a.[Role] = N'Diễn viên';

    IF NOT EXISTS (SELECT 1 FROM @Directors)
        THROW 50010, 'No directors found in dbo.Artist (Role = Đạo diễn).', 1;

    IF (SELECT COUNT(*) FROM @Actors) < 5
        THROW 50011, 'Not enough actors in dbo.Artist (Role = Diễn viên). Need at least 5.', 1;

    ------------------------------------------------------------
    -- 3) Dọn gán cũ (chỉ cho 20 show này) để đảm bảo đúng số lượng
    ------------------------------------------------------------
    DELETE sa
    FROM dbo.ShowArtist sa
    JOIN @ShowList s ON s.ShowID = sa.ShowID;

    ------------------------------------------------------------
    -- 4) Gán 1 đạo diễn / show (random)
    ------------------------------------------------------------
    INSERT INTO dbo.ShowArtist(ShowID, ArtistID)
    SELECT s.ShowID, d.ArtistID
    FROM @ShowList s
    CROSS APPLY (SELECT TOP 1 ArtistID FROM @Directors ORDER BY NEWID()) d;

    ------------------------------------------------------------
    -- 5) Gán 5 diễn viên / show (random, chống trùng)
    ------------------------------------------------------------
    ;WITH pick AS (
        SELECT s.ShowID, a.ArtistID,
               ROW_NUMBER() OVER (PARTITION BY s.ShowID ORDER BY NEWID()) AS rn
        FROM @ShowList s
        CROSS JOIN @Actors a
    )
    INSERT INTO dbo.ShowArtist(ShowID, ArtistID)
    SELECT p.ShowID, p.ArtistID
    FROM pick p
    WHERE p.rn <= 5
      AND NOT EXISTS (
          SELECT 1
          FROM dbo.ShowArtist sa
          WHERE sa.ShowID = p.ShowID AND sa.ArtistID = p.ArtistID
      );

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH
GO

------------------------------------------------------------
-- 6) CHECK: mỗi show phải có 6 người (1 đạo diễn + 5 diễn viên)
------------------------------------------------------------
SELECT
    sh.ShowName,
    SUM(CASE WHEN a.[Role] = N'Đạo diễn' THEN 1 ELSE 0 END) AS DirectorCount,
    SUM(CASE WHEN a.[Role] = N'Diễn viên' THEN 1 ELSE 0 END) AS ActorCount,
    COUNT(*) AS TotalAssigned
FROM dbo.ShowArtist sa
JOIN dbo.[Show] sh ON sh.ShowID = sa.ShowID
JOIN dbo.Artist a ON a.ArtistID = sa.ArtistID
WHERE sh.ShowName IN (
    N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
    N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
    N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
    N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
)
GROUP BY sh.ShowName
ORDER BY sh.ShowName;
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 1) Update Status random: Ongoing / Upcoming
    ------------------------------------------------------------
    ;WITH target AS (
        SELECT ShowID
        FROM dbo.[Show]
        WHERE ShowName IN (
            N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
            N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
            N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
            N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
        )
    )
    UPDATE sh
    SET sh.Status = CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Ongoing' ELSE 'Upcoming' END
    FROM dbo.[Show] sh
    JOIN target t ON t.ShowID = sh.ShowID;

    ------------------------------------------------------------
    -- 2) Update Description (không ký tự đặc biệt)
    --    Chỉ chữ và khoảng trắng
    ------------------------------------------------------------
    ;WITH d AS (
        SELECT * FROM (VALUES
            (N'Anh Trai Say Ai',             N'Mot dem hai kich doi thuong voi nhieu bat ngo'),
            (N'Bong Dan Ong',                N'Cau chuyen tam ly sau sac ve ban nga va bi mat'),
            (N'Chuyen 2 Chang',              N'Hanh trinh tinh ban va tinh yeu tre trung'),
            (N'Chuyen Ay La Chuyen Nho',     N'Nhung dieu nho tao nen hanh trinh lon'),
            (N'Chuyen Cu Minh Bo Qua',       N'Buong bo qua khu va bat dau lai'),
            (N'Chuyen Tinh Bangkok',         N'Khong khi lang man vui tuoi va day cam xuc'),
            (N'Dai Nao Thanh Bombay',        N'Tiet tau soi dong kich tinh va hai huoc'),
            (N'Dien Thoai Nua Dem',          N'Mot cuoc goi thay doi moi quyet dinh'),
            (N'Duyen Ma Tinh Nguoi',         N'Hai huoc va huyền bi trong mot moi duyen la'),
            (N'Escape Room Can Nha Ma Quai', N'Tro choi sinh ton trong can nha bi an'),
            (N'Hon Ma Co Dao Hat',           N'Cau chuyen loi hua va am nhac con dang do'),
            (N'Hot Go Noi Loan',             N'Mau thuan bung no tu nhung dieu nho nhat'),
            (N'Huyet Oan',                   N'Bi an nhan qua va su that bat ngo'),
            (N'Ky Nghi Kinh Hoang',          N'Ky nghi bien thanh ac mong va bi mat'),
            (N'Lo Vo Tieu Lam',              N'Hai tinh huong ve gia dinh va han gan'),
            (N'Ngay Hoi Cai Bang',           N'Ngay hoi nao nhiet va nhung man dien bat dac di'),
            (N'Nghiep Quat',                 N'Cau chuyen ve nghiep va lua chon con nguoi'),
            (N'Ngoi Lang Ma',                N'Ngôi lang bi bo hoang va nhung am thanh la'),
            (N'Nguoc Gio',                   N'Nguoc dong so phan de tim lai niem tin'),
            (N'Ong Gia Doan Lo To',          N'Cau chuyen am ap ve gia dinh va san khau')
        ) v(ShowName, NewDescription)
    )
    UPDATE sh
    SET sh.Description = d.NewDescription
    FROM dbo.[Show] sh
    JOIN d ON d.ShowName = sh.ShowName;

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH
GO

------------------------------------------------------------
-- 3) CHECK nhanh
------------------------------------------------------------
SELECT ShowName, Status, Description
FROM dbo.[Show]
WHERE ShowName IN (
    N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
    N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
    N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
    N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
)
ORDER BY ShowName;
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 1) Tham số thời gian
    ------------------------------------------------------------
    DECLARE @StartDate DATE = '2026-01-01';
    DECLARE @EndDate   DATE = '2026-05-31';

    ------------------------------------------------------------
    -- 2) Update ShowSchedule
    --    Random ngày trong khoảng Jan–May 2026
    --    Random giờ: 18:00 / 20:00 / 21:30
    ------------------------------------------------------------
    UPDATE ss
    SET ss.ShowTime =
        DATEADD(MINUTE,
            CASE ABS(CHECKSUM(NEWID())) % 3
                WHEN 0 THEN 18 * 60       -- 18:00
                WHEN 1 THEN 20 * 60       -- 20:00
                ELSE (21 * 60 + 30)       -- 21:30
            END,
            CONVERT(DATETIME,
                DATEADD(
                    DAY,
                    ABS(CHECKSUM(NEWID())) % (DATEDIFF(DAY, @StartDate, @EndDate) + 1),
                    @StartDate
                )
            )
        )
    FROM dbo.ShowSchedule ss
    JOIN dbo.[Show] sh ON sh.ShowID = ss.ShowID
    WHERE sh.Status IN ('Ongoing', 'Upcoming');

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH;
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 1) Cập nhật STATUS cho SHOW: Ongoing / Upcoming (random)
    ------------------------------------------------------------
    ;WITH targetShow AS (
        SELECT ShowID
        FROM dbo.[Show]
        WHERE ShowName IN (
            N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
            N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
            N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
            N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
        )
    )
    UPDATE sh
    SET sh.Status = CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Ongoing' ELSE 'Upcoming' END
    FROM dbo.[Show] sh
    JOIN targetShow t ON t.ShowID = sh.ShowID;

    ------------------------------------------------------------
    -- 2) Random lại SHOWTIME trong 2026-01 -> 2026-05
    --    + Fix STATUS của SCHEDULE: Ongoing / Upcoming (random)
    --    (Sửa luôn các dòng Status bị bẩn kiểu datetime)
    ------------------------------------------------------------
    DECLARE @StartDate DATE = '2026-01-01';
    DECLARE @EndDate   DATE = '2026-05-31';

    ;WITH targetSchedule AS (
        SELECT ss.ScheduleID
        FROM dbo.ShowSchedule ss
        JOIN dbo.[Show] sh ON sh.ShowID = ss.ShowID
        WHERE sh.ShowName IN (
            N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
            N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
            N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
            N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
        )
    )
    UPDATE ss
    SET
        ss.ShowTime =
            DATEADD(MINUTE,
                CASE ABS(CHECKSUM(NEWID())) % 3
                    WHEN 0 THEN 18 * 60        -- 18:00
                    WHEN 1 THEN 20 * 60        -- 20:00
                    ELSE (21 * 60 + 30)        -- 21:30
                END,
                CONVERT(DATETIME,
                    DATEADD(
                        DAY,
                        ABS(CHECKSUM(NEWID())) % (DATEDIFF(DAY, @StartDate, @EndDate) + 1),
                        @StartDate
                    )
                )
            ),
        ss.Status = CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Ongoing' ELSE 'Upcoming' END
    FROM dbo.ShowSchedule ss
    JOIN targetSchedule t ON t.ScheduleID = ss.ScheduleID;

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH;
GO

------------------------------------------------------------
-- 3) CHECK nhanh: còn Cancelled không + showtime đúng Jan-May 2026 không
------------------------------------------------------------
SELECT
    SUM(CASE WHEN ss.Status = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledCount,
    MIN(ss.ShowTime) AS MinShowTime,
    MAX(ss.ShowTime) AS MaxShowTime
FROM dbo.ShowSchedule ss
JOIN dbo.[Show] sh ON sh.ShowID = ss.ShowID
WHERE sh.ShowName IN (
    N'Anh Trai Say Ai',N'Bong Dan Ong',N'Chuyen 2 Chang',N'Chuyen Ay La Chuyen Nho',N'Chuyen Cu Minh Bo Qua',
    N'Chuyen Tinh Bangkok',N'Dai Nao Thanh Bombay',N'Dien Thoai Nua Dem',N'Duyen Ma Tinh Nguoi',
    N'Escape Room Can Nha Ma Quai',N'Hon Ma Co Dao Hat',N'Hot Go Noi Loan',N'Huyet Oan',N'Ky Nghi Kinh Hoang',
    N'Lo Vo Tieu Lam',N'Ngay Hoi Cai Bang',N'Nghiep Quat',N'Ngoi Lang Ma',N'Nguoc Gio',N'Ong Gia Doan Lo To'
);
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 1) Danh sách Promotion cho năm 2026
    ------------------------------------------------------------
    DECLARE @Promo2026 TABLE (
        Name NVARCHAR(200),
        Code VARCHAR(50),
        DiscountType VARCHAR(20),
        DiscountValue DECIMAL(12,2),
        MinOrderAmount DECIMAL(12,2),
        MaxDiscount DECIMAL(12,2),
        StartDate DATETIME,
        EndDate DATETIME,
        MaxUsage INT,
        MaxUsagePerUser INT
    );

    INSERT INTO @Promo2026 VALUES
    (N'Chao mung nam moi 2026',      'WELCOME2026', 'Percentage', 15, 100000, 50000, '2026-01-01', '2026-12-31', NULL, 1),
    (N'Tiet kiem dau nam',           'SAVE2026',    'Fixed',      100000, 500000, NULL, '2026-01-01', '2026-06-30', 500, 3),
    (N'Cuoi tuan sieu sale',         'WEEKEND26',   'Percentage', 30, 200000, 150000, '2026-02-01', '2026-02-28', 200, 1),
    (N'Le tinh nhan',                'VAL26',       'Fixed',      140000, 400000, NULL, '2026-02-10', '2026-02-14', 300, 1),
    (N'Khach than thiet',            'LOYAL26',     'Percentage', 20, 300000, 200000, '2026-03-01', '2026-12-31', NULL, NULL),
    (N'Sinh vien vui ve',            'STUDENT26',   'Percentage', 15, 100000, 80000,  '2026-01-01', '2026-12-31', NULL, NULL),
    (N'Giua nam uu dai',             'MIDYEAR26',   'Fixed',      200000, 800000, NULL, '2026-06-01', '2026-06-30', 300, 1),
    (N'Xem phim ca nhom',             'GROUP26',     'Percentage', 25, 1000000,300000, '2026-01-01', '2026-12-31', NULL, NULL);

    ------------------------------------------------------------
    -- 2) Chọn random 1 hoặc 2 promotion để INACTIVE
    ------------------------------------------------------------
    DECLARE @InactiveCount INT = CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 1 ELSE 2 END;

    DECLARE @Inactive TABLE(Code VARCHAR(50) PRIMARY KEY);

    INSERT INTO @Inactive(Code)
    SELECT TOP (@InactiveCount) Code
    FROM @Promo2026
    ORDER BY NEWID();

    ------------------------------------------------------------
    -- 3) Insert Promotion (chống trùng Code)
    ------------------------------------------------------------
    INSERT INTO dbo.Promotion (
        Name, Code, DiscountType, DiscountValue,
        MinOrderAmount, MaxDiscount,
        StartDate, EndDate,
        Status, MaxUsage, MaxUsagePerUser
    )
    SELECT
        p.Name,
        p.Code,
        p.DiscountType,
        p.DiscountValue,
        p.MinOrderAmount,
        p.MaxDiscount,
        p.StartDate,
        p.EndDate,
        CASE WHEN i.Code IS NOT NULL THEN 'INACTIVE' ELSE 'ACTIVE' END,
        p.MaxUsage,
        p.MaxUsagePerUser
    FROM @Promo2026 p
    LEFT JOIN @Inactive i ON i.Code = p.Code
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo.Promotion x WHERE x.Code = p.Code
    );

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH;
GO

USE BookingStageDB;
GO
SET NOCOUNT ON;

BEGIN TRY
    BEGIN TRAN;

    ------------------------------------------------------------
    -- 0) Range publish date: 08 -> 13/01/2026
    ------------------------------------------------------------
    DECLARE @FromDT DATETIME = '2026-01-08 00:00:00';
    DECLARE @ToDT   DATETIME = '2026-01-13 23:59:59';

    ------------------------------------------------------------
    -- 1) Pick author UserID (prefer ADMIN else any)
    ------------------------------------------------------------
    DECLARE @AuthorUserID INT;

    SELECT TOP 1 @AuthorUserID = u.UserID
    FROM dbo.[User] u
    JOIN dbo.Role r ON r.RoleID = u.RoleID
    WHERE r.RoleName = 'ADMIN'
    ORDER BY u.UserID;

    IF @AuthorUserID IS NULL
    BEGIN
        SELECT TOP 1 @AuthorUserID = u.UserID
        FROM dbo.[User] u
        ORDER BY u.UserID;
    END

    ------------------------------------------------------------
    -- 2) Seed list (Title, Summary, Content, ThumbFile)
    --    ThumbnailUrl will be /assets/images/news/<file>
    ------------------------------------------------------------
    DECLARE @Seed TABLE(
        Title NVARCHAR(200),
        Summary NVARCHAR(500),
        Content NVARCHAR(MAX),
        ThumbFile NVARCHAR(255)
    );

    INSERT INTO @Seed(Title, Summary, Content, ThumbFile) VALUES
    (N'Khai man mua dien thang mot 2026', N'Cong bo lich dien moi va cac show noi bat trong thang mot', N'Lich dien thang mot 2026 da duoc cap nhat voi nhieu show hap dan he thong da san sang cho mua ve nhanh gon', N'1.jpg'),
    (N'Huong dan chon ghe de co trai nghiem tot', N'Goi y ghe VIP va ghe thuong theo tung khu vuc san khau', N'Khu VIP phu hop cho tam nhin rong va am thanh ro khu thuong toi uu cho gia ve va trai nghiem can bang', N'2.png'),
    (N'Tong hop show noi bat tu ngay 8 den 13', N'Nhung suat dien duoc quan tam nhat trong tuan', N'Tuan nay co nhieu show dang duoc yeu thich ban co the chon suat phu hop va dat ve nhanh de giu ghe dep', N'3.jpg'),
    (N'Gioi thieu dan nghe si tham gia mua dien', N'Dien vien va dao dien tao nen nhung dem dien an tuong', N'Doi ngu nghe si duoc lua chon ky luong voi nhieu guong mat noi bat mang toi cam xuc manh va thong diep ro rang', N'4.jpg'),
    (N'Cap nhat quy trinh check in bang ma QR', N'Check in nhanh giam thoi gian cho doi tai cong vao', N'Ve dien tu voi ma QR giup xac thuc nhanh giam un tac khan gia chi can mo ma QR de vao khu vuc ngoi', N'5.jpg'),
    (N'Khong gian san khau va anh sang da duoc nang cap', N'Trang tri moi tang hieu ung thi giac cho khan gia', N'He thong anh sang va am thanh da duoc can chinh de tao khong gian song dong va giup nguoi xem tap trung vao noi dung', N'cheo-2_1684483730.jpg'),
    (N'Net dep san khau truyen thong trong doi song hien dai', N'Giu gin gia tri va mo rong ket noi voi nguoi tre', N'Nhieu tiet muc ket hop yeu to truyen thong va cach ke chuyen hien dai de gan hon voi khan gia tre', N'Kich-hat-dan-toc.jpg'),
    (N'Hau truong tap luyen truoc gio mo man', N'Cau chuyen tap luyen nghiem tuc cua ca doan', N'Hau truong luon soi noi voi lich tap day du moi chi tiet duoc chuan bi ky luong de mang toi suat dien chat luong', N'ca7.jpg'),
    (N'Khoanh khac dang nho tu nhung dem dien', N'Hinh anh tu lieu noi bat duoc cap nhat hang tuan', N'Bo suu tap hinh anh ghi lai nhung khoanh khac dang nho tu nhieu suat dien ban co the xem va chia se cung ban be', N'IMG_0359_1685070063-2048x1365.jpg'),
    (N'Goi y lich xem cuoi tuan', N'Chon show phu hop de di cung gia dinh va ban be', N'Cuoi tuan la thoi diem ly tuong de thu gian ban co the chon show hai huoc hoac cam dong tuy so thich', N'vo-dien-dem-trang-14122022.jpg');

    ------------------------------------------------------------
    -- 3) Insert News
    --    - Slug auto generate: lower + replace spaces with hyphen + append yyyymmdd-rand
    --    - Status: Public
    --    - IsDeleted: 0
    --    - PublishDate random in range
    ------------------------------------------------------------
    ;WITH prepared AS (
        SELECT
            s.Title,
            s.Summary,
            s.Content,
            CAST(N'/assets/images/news/' + s.ThumbFile AS NVARCHAR(500)) AS ThumbnailUrl,
            -- slug: normalize
            LOWER(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        TRANSLATE(s.Title,
                                            N'áàảãạăắằẳẵặâấầẩẫậđéèẻẽẹêếềểễệíìỉĩịóòỏõọôốồổỗộơớờởỡợúùủũụưứừửữựýỳỷỹỵ',
                                            N'aaaaaaaaaaaaaaaaadeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyy'
                                        ),
                                        N'  ', N' '
                                    ),
                                    N' ', N'-'
                                ),
                                N'/', N'-'
                            ),
                            N'&', N'and'
                        ),
                        N'--', N'-'
                    ),
                    N'''', N''
                )
            )
            + '-' + CONVERT(VARCHAR(8), DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 6, '2026-01-08'), 112)
            + '-' + RIGHT(CONVERT(VARCHAR(10), ABS(CHECKSUM(NEWID()))), 4)
            AS Slug,
            DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % (DATEDIFF(MINUTE, @FromDT, @ToDT) + 1), @FromDT) AS PublishDate
        FROM @Seed s
    )
    INSERT INTO dbo.News(
        Title, Content, CreatedAt, UpdatedAt, UserID,
        Slug, Summary, ThumbnailUrl, Status, IsDeleted, PublishDate
    )
    SELECT
        p.Title,
        p.Content,
        p.PublishDate,      -- CreatedAt
        NULL,               -- UpdatedAt
        @AuthorUserID,
        p.Slug,
        p.Summary,
        p.ThumbnailUrl,
        'Public',
        0,
        p.PublishDate
    FROM prepared p
    WHERE NOT EXISTS (SELECT 1 FROM dbo.News n WHERE n.Slug = p.Slug)
      AND NOT EXISTS (SELECT 1 FROM dbo.News n WHERE n.Title = p.Title);

    COMMIT TRAN;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRAN;
    THROW;
END CATCH;
GO

------------------------------------------------------------
-- 4) Check
------------------------------------------------------------
SELECT TOP (50)
    NewsID, Title, Slug, Summary, ThumbnailUrl, Status, IsDeleted, PublishDate, CreatedAt, UserID
FROM dbo.News
ORDER BY NewsID DESC;
GO

SELECT
    PromotionID,
    Code,
    Name,
    Status,
    StartDate,
    EndDate
FROM dbo.Promotion
WHERE EndDate < GETDATE()
ORDER BY PromotionID;


USE BookingStageDB;

INSERT INTO dbo.Recruitment (UserID, Title, Description, Requirement, Location, Salary, Status, Deadline, LogoUrl)
VALUES
-- 1
(1, N'Tuyển Nhân viên Truyền thông', 
 N'Truyền thông đa nền tảng cho các dự án giải trí của MTP Entertainment.', 
 N'Có kinh nghiệm viết nội dung, quản lý mạng xã hội.', 
 N'TP. Hồ Chí Minh', N'12-15 triệu', N'Open', '2026-01-31', N'assets/images/logo/logo-mtp.jpeg'),

-- 2
(1, N'Tuyển Trợ lý Giám đốc', 
 N'Hỗ trợ công việc điều hành và quản lý lịch trình cho giám đốc công ty Senvang.', 
 N'Tốt nghiệp đại học, giao tiếp tốt, linh hoạt thời gian.', 
 N'Hà Nội', N'15-20 triệu', N'Open', '2026-02-05', N'assets/images/logo/logo-senvang.jpeg'),

-- 3
(1, N'Tuyển Lập trình viên Frontend', 
 N'Phát triển giao diện website và ứng dụng cho hệ thống giáo dục ITECOM.', 
 N'Biết ReactJS, HTML/CSS, có kinh nghiệm tối ưu UI/UX.', 
 N'TP. Đà Nẵng', N'18-25 triệu', N'Open', '2026-01-25', N'assets/images/logo/logo-itecom.jpeg'),

-- 4
(1, N'Tuyển Chuyên viên Tư vấn Việc làm', 
 N'Tư vấn và hỗ trợ người lao động tại Trung tâm Dịch vụ Việc làm Lâm Đồng.', 
 N'Tốt nghiệp ngành xã hội học, có kỹ năng giao tiếp.', 
 N'Lâm Đồng', N'10-12 triệu', N'Open', '2026-02-10', N'assets/images/logo/logo-vieclamlamdong.png'),

-- 5
(1, N'Tuyển Kiến trúc sư Thiết kế Nhà ở', 
 N'Thiết kế bản vẽ và phối cảnh cho các dự án dân dụng của NUCEWALL.', 
 N'Tốt nghiệp kiến trúc, sử dụng tốt AutoCAD, SketchUp.', 
 N'TP. Hồ Chí Minh', N'20-30 triệu', N'Open', '2026-01-28', N'assets/images/logo/logo-nucewall.jpeg'),

-- 6
(1, N'Tuyển Nhân viên Marketing Online', 
 N'Triển khai chiến dịch quảng cáo cho sản phẩm giải trí MTP.', 
 N'Biết chạy ads Facebook, Google, có tư duy sáng tạo.', 
 N'TP. Hồ Chí Minh', N'12-18 triệu', N'Open', '2026-02-03', N'assets/images/logo/logo-mtp.jpeg'),

-- 7
(1, N'Tuyển Thiết kế đồ họa', 
 N'Thiết kế poster, banner và ấn phẩm truyền thông cho Senvang.', 
 N'Sử dụng thành thạo Photoshop, Illustrator.', 
 N'Hà Nội', N'14-20 triệu', N'Open', '2026-02-07', N'assets/images/logo/logo-senvang.jpeg'),

-- 8
(1, N'Tuyển Giảng viên CNTT', 
 N'Giảng dạy các môn lập trình tại trung tâm ITECOM.', 
 N'Có kinh nghiệm giảng dạy, tốt nghiệp ngành CNTT.', 
 N'TP. Đà Nẵng', N'20-25 triệu', N'Open', '2026-01-30', N'assets/images/logo/logo-itecom.jpeg'),

-- 9
(1, N'Tuyển Nhân viên Hành chính', 
 N'Quản lý hồ sơ, hỗ trợ công tác hành chính tại Trung tâm Việc làm.', 
 N'Tốt nghiệp cao đẳng, sử dụng tốt Word/Excel.', 
 N'Lâm Đồng', N'8-10 triệu', N'Open', '2026-02-12', N'assets/images/logo/logo-vieclamlamdong.png'),

-- 10
(1, N'Tuyển Kỹ sư giám sát công trình', 
 N'Giám sát thi công các dự án nhà ở của NUCEWALL.', 
 N'Có chứng chỉ giám sát, kinh nghiệm thực tế.', 
 N'TP. Hồ Chí Minh', N'25-35 triệu', N'Open', '2026-02-01', N'assets/images/logo/logo-nucewall.jpeg');
