/* =====================================================================
   YagizGulsen Portfolyo Sitesi - Veritabanı Kurulum Scripti (MSSQL)

   Migration KULLANMIYORUZ.
   Veritabanı ve tablolar bu script ile SQL Server üzerinde oluşturulur.
   Entity Framework ise sadece Web.config'teki bağlantı cümlesi
   (connection string) ile bu veritabanına BAĞLANIR.

   Tablolar (6 adet):
     1) About     -> Hakkımda bilgisi
     2) Category  -> Proje kategorileri
     3) Project   -> Projeler (Category ile ilişkili: bire-çok)
     4) Skill     -> Yetenekler
     5) Message   -> İletişim formundan gelen mesajlar
     6) Admin     -> Yönetim paneli kullanıcısı
   ===================================================================== */

IF DB_ID(N'YagizGulsenDb') IS NULL
    CREATE DATABASE YagizGulsenDb;
GO

USE YagizGulsenDb;
GO

/* ---------- 1) About ---------- */
IF OBJECT_ID(N'dbo.About', N'U') IS NULL
CREATE TABLE dbo.About
(
    Id          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName    NVARCHAR(100)  NOT NULL,
    Title       NVARCHAR(100)  NOT NULL,
    Description NVARCHAR(2000) NOT NULL,
    ImageUrl    NVARCHAR(300)  NULL,
    Email       NVARCHAR(100)  NOT NULL,
    GithubUrl   NVARCHAR(300)  NULL
);
GO

/* ---------- 2) Category ---------- */
IF OBJECT_ID(N'dbo.Category', N'U') IS NULL
CREATE TABLE dbo.Category
(
    Id   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);
GO

/* ---------- 3) Project ---------- */
/* CategoryId bir yabancı anahtardır (foreign key):
   Bir kategorinin birden çok projesi olabilir (bire-çok ilişki). */
IF OBJECT_ID(N'dbo.Project', N'U') IS NULL
CREATE TABLE dbo.Project
(
    Id          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title       NVARCHAR(100)  NOT NULL,
    Description NVARCHAR(1000) NOT NULL,
    ImageUrl    NVARCHAR(300)  NULL,
    ProjectUrl  NVARCHAR(300)  NULL,
    CategoryId  INT NOT NULL,
    CONSTRAINT FK_Project_Category FOREIGN KEY (CategoryId) REFERENCES dbo.Category(Id)
);
GO

/* ---------- 4) Skill ---------- */
IF OBJECT_ID(N'dbo.Skill', N'U') IS NULL
CREATE TABLE dbo.Skill
(
    Id      INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name    NVARCHAR(50) NOT NULL,
    [Level] INT NOT NULL CONSTRAINT CK_Skill_Level CHECK ([Level] BETWEEN 0 AND 100)
);
GO

/* ---------- 5) Message ---------- */
IF OBJECT_ID(N'dbo.Message', N'U') IS NULL
CREATE TABLE dbo.Message
(
    Id          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName    NVARCHAR(100)  NOT NULL,
    Email       NVARCHAR(100)  NOT NULL,
    Subject     NVARCHAR(150)  NOT NULL,
    Content     NVARCHAR(2000) NOT NULL,
    IsRead      BIT NOT NULL CONSTRAINT DF_Message_IsRead DEFAULT (0),
    CreatedDate DATETIME NOT NULL CONSTRAINT DF_Message_CreatedDate DEFAULT (GETDATE())
);
GO

/* ---------- 6) Admin ---------- */
/* Şifre açık yazı olarak değil, SHA256 özeti (hash) olarak saklanır. */
IF OBJECT_ID(N'dbo.Admin', N'U') IS NULL
CREATE TABLE dbo.Admin
(
    Id           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    UserName     NVARCHAR(50) NOT NULL CONSTRAINT UQ_Admin_UserName UNIQUE,
    PasswordHash NVARCHAR(64) NOT NULL
);
GO

/* =====================================================================
   Örnek veriler (tablolar boşsa eklenir).
   Hepsi yönetim panelinden değiştirilebilir.
   ===================================================================== */

IF NOT EXISTS (SELECT 1 FROM dbo.About)
INSERT INTO dbo.About (FullName, Title, Description, ImageUrl, Email, GithubUrl)
VALUES (N'Yağız Gülsen',
        N'Yazılım Geliştirici',
        N'Nesne Tabanlı Programlama dersi için hazırladığım portfolyo siteme hoş geldiniz. Bu site katmanlı mimari ile ASP.NET Web Forms, Entity Framework ve MSSQL kullanılarak geliştirildi.',
        N'Content/images/yagiz-gulsen.jpg',
        N'gulsenyagiz17@gmail.com',
        N'https://github.com/Prettyinmylife');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Category)
INSERT INTO dbo.Category (Name) VALUES (N'Web'), (N'Masaüstü'), (N'Mobil');
GO

/* Site en yeni projeyi en başta gösterir; bu yüzden ana proje (Portfolyo Sitesi) en son eklenir. */
IF NOT EXISTS (SELECT 1 FROM dbo.Project)
INSERT INTO dbo.Project (Title, Description, ImageUrl, ProjectUrl, CategoryId)
VALUES
 (N'Hava Durumu Uygulaması',
  N'Seçilen şehrin günlük hava durumunu gösteren basit mobil uygulama. (Örnek proje)',
  NULL, NULL, (SELECT Id FROM dbo.Category WHERE Name = N'Mobil')),
 (N'Kütüphane Otomasyonu',
  N'Kitap, üye ve emanet işlemlerinin takip edildiği C# Windows Forms uygulaması. (Örnek proje)',
  NULL, NULL, (SELECT Id FROM dbo.Category WHERE Name = N'Masaüstü')),
 (N'e-Fatura Denetim',
  N'e-Fatura dosyalarındaki hesap hatalarını, yanlış kimlik numaralarını ve mükerrer kayıtları bulan komut satırı aracı. Python ile yazıldı, 57 testle deneniyor.',
  NULL, N'https://github.com/Prettyinmylife/efatura-denetim', (SELECT Id FROM dbo.Category WHERE Name = N'Masaüstü')),
 (N'Randevu API',
  N'Boş saatleri hesaplayan, randevu alan ve iptal eden servis. Aynı saate iki kişinin yazılmasını veritabanı düzeyinde engelliyor. C#, ASP.NET Core, EF Core ve PostgreSQL kullanıldı.',
  NULL, N'https://github.com/Prettyinmylife/randevu-api', (SELECT Id FROM dbo.Category WHERE Name = N'Web')),
 (N'Ders Programı',
  N'Dersleri ve şubeleri yazınca çakışmayan bütün haftalık programları bulup sıralayan sayfa. React ve TypeScript ile geliştirildi.',
  N'Content/images/ders-programi.jpg', N'https://github.com/Prettyinmylife/ders-programi', (SELECT Id FROM dbo.Category WHERE Name = N'Web')),
 (N'Portfolyo Sitesi',
  N'Katmanlı mimari (Core, Entity, DTO, DataProvider, Business, UI) ile geliştirilen, yönetim panelli kişisel portfolyo sitesi. ASP.NET Web Forms, Entity Framework 6 ve MSSQL kullanıldı.',
  N'Content/images/portfolyo-sitesi.jpg', NULL, (SELECT Id FROM dbo.Category WHERE Name = N'Web'));
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Skill)
INSERT INTO dbo.Skill (Name, [Level])
VALUES (N'C#', 85), (N'ASP.NET Web Forms', 75), (N'Entity Framework', 70),
       (N'MSSQL', 70), (N'HTML & CSS', 80), (N'JavaScript', 60);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Message)
INSERT INTO dbo.Message (FullName, Email, Subject, Content, IsRead, CreatedDate)
VALUES (N'Örnek Ziyaretçi', N'ziyaretci@example.com', N'Merhaba',
        N'Bu, iletişim formundan gelmiş örnek bir mesajdır. Yönetim panelinden okundu olarak işaretleyebilir veya silebilirsiniz.',
        0, GETDATE());
GO

/* Yönetim paneli girişi ->  Kullanıcı adı: admin   Şifre: 123456
   HASHBYTES ile '123456' metninin SHA256 özeti hesaplanıp saklanır. */
IF NOT EXISTS (SELECT 1 FROM dbo.Admin)
INSERT INTO dbo.Admin (UserName, PasswordHash)
VALUES (N'admin', CONVERT(NVARCHAR(64), HASHBYTES('SHA2_256', '123456'), 2));
GO
