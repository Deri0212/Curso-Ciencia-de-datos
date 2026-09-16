USE [master]
GO
/****** Objeto: Database [db_farmacia_examen_mod4] Fecha de script: 11/9/2026 11:39:40 ******/
CREATE DATABASE [db_farmacia_examen_mod4]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'db_farmacia_examen_mod4', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\db_farmacia_examen_mod4.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'db_farmacia_examen_mod4_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\db_farmacia_examen_mod4_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [db_farmacia_examen_mod4].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ARITHABORT OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET  ENABLE_BROKER 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET  MULTI_USER 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET DB_CHAINING OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET QUERY_STORE = ON
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [db_farmacia_examen_mod4]
GO
/****** Objeto: Table [dbo].[Clientes] Fecha de script: 11/9/2026 11:39:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Clientes](
	[Cliente_ID] [float] NOT NULL,
	[Nombre] [nvarchar](255) NOT NULL,
	[Telefono] [nvarchar](255) NOT NULL,
	[Provincia] [nvarchar](255) NOT NULL,
	[Tipo_Seguro] [nvarchar](255) NOT NULL
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Medicamentos] Fecha de script: 11/9/2026 11:39:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Medicamentos](
	[Medicamento_ID] [float] NOT NULL,
	[Nombre] [nvarchar](255) NOT NULL,
	[Categoria] [nvarchar](255) NOT NULL,
	[Precio_Unitario] [float] NOT NULL,
	[Requiere_Receta] [nvarchar](255) NOT NULL
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Sucursales] Fecha de script: 11/9/2026 11:39:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Sucursales](
	[Sucursal_ID] [float] NOT NULL,
	[Nombre] [nvarchar](255) NOT NULL,
	[Provincia] [nvarchar](255) NOT NULL,
	[Encargado] [nvarchar](255) NOT NULL
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Ventas] Fecha de script: 11/9/2026 11:39:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ventas](
	[Venta_ID] [float] NOT NULL,
	[Fecha] [datetime] NOT NULL,
	[Sucursal_ID] [float] NOT NULL,
	[Cliente_ID] [float] NOT NULL,
	[Medicamento_ID] [float] NOT NULL,
	[Cantidad] [float] NOT NULL,
	[Precio_Unitario] [float] NOT NULL,
	[Total] [float] NOT NULL
) ON [PRIMARY]
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (1, N'María Fernández', N'83767393', N'Heredia', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (2, N'Juan Pérez', N'88013380', N'Guanacaste', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (3, N'Ana Gómez', N'89037972', N'Limón', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (4, N'Carlos Rodríguez', N'88963259', N'Limón', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (5, N'Laura Jiménez', N'84079983', N'Puntarenas', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (6, N'Diego Castro', N'84960368', N'Limón', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (7, N'Sofía Rojas', N'81236916', N'Cartago', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (8, N'Andrés Mora', N'88183854', N'San José', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (9, N'Valeria Chacón', N'84896553', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (10, N'Luis Herrera', N'81710270', N'Heredia', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (11, N'Camila Araya', N'87824452', N'Puntarenas', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (12, N'José Fernández', N'81571600', N'Cartago', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (13, N'Gabriela Salas', N'89347542', N'Guanacaste', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (14, N'Kevin Brenes', N'87181508', N'San José', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (15, N'Paola Quirós', N'82484177', N'San José', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (16, N'Esteban Alvarado', N'88602219', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (17, N'Natalia Cordero', N'86753266', N'Heredia', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (18, N'Mario Sánchez', N'83534996', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (19, N'Fernanda Ureña', N'81623098', N'Heredia', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (20, N'Ricardo Gómez', N'82251971', N'Limón', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (21, N'Melissa Zamora', N'84499093', N'Guanacaste', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (22, N'Alejandro Vega', N'82189954', N'San José', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (23, N'Karla Monge', N'88991413', N'Puntarenas', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (24, N'Daniel Rodríguez', N'84373552', N'Cartago', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (25, N'Priscilla Barrantes', N'89989619', N'Heredia', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (26, N'Rebeca Solís', N'87127383', N'Heredia', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (27, N'Fabián Guzmán', N'87472275', N'Cartago', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (28, N'Tatiana Campos', N'87485958', N'Cartago', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (29, N'Roberto Miranda', N'82564685', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (30, N'Silvia Navarro', N'89321679', N'San José', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (31, N'Óscar Delgado', N'82176361', N'Puntarenas', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (32, N'Marcela Vindas', N'89760606', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (33, N'Iván Rojas', N'86345911', N'Puntarenas', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (34, N'Grettel Salazar', N'82890953', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (35, N'Randall Cordero', N'83853667', N'Guanacaste', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (36, N'Vanessa Ugalde', N'86576380', N'Cartago', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (37, N'Mauricio Zúñiga', N'86144128', N'Alajuela', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (38, N'Wendy Chavarría', N'83830189', N'San José', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (39, N'Sergio Blanco', N'88192649', N'Cartago', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (40, N'Adriana Rivera', N'81615679', N'Guanacaste', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (41, N'Bryan Contreras', N'85052586', N'Heredia', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (42, N'Yolanda Méndez', N'81239289', N'Cartago', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (43, N'Emmanuel Vargas', N'89491517', N'Heredia', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (44, N'Cindy Ramírez', N'85147458', N'Alajuela', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (45, N'Warner Aguilar', N'82163250', N'Heredia', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (46, N'Shirley Duarte', N'89106296', N'San José', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (47, N'Pablo Cascante', N'81875328', N'Limón', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (48, N'Ericka Chaves', N'85863289', N'San José', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (49, N'Alonso Villalobos', N'85170724', N'Alajuela', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (50, N'Marjorie Obando', N'82165198', N'Limón', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (51, N'Kenneth Solano', N'83451397', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (52, N'Yorleny Umaña', N'89035836', N'San José', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (53, N'Federico Brenes', N'83341909', N'Guanacaste', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (54, N'Hazel Porras', N'89037404', N'San José', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (55, N'Minor Araya', N'87135843', N'Limón', N'CCSS')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (56, N'Xinia Calderón', N'87186739', N'Puntarenas', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (57, N'Geovanny Rojas', N'89127865', N'Puntarenas', N'Privado')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (58, N'Lourdes Hidalgo', N'86167001', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (59, N'Wilmer Castro', N'85630206', N'Alajuela', N'Ninguno')
GO
INSERT [dbo].[Clientes] ([Cliente_ID], [Nombre], [Telefono], [Provincia], [Tipo_Seguro]) VALUES (60, N'Yamileth Barquero', N'81171690', N'Heredia', N'Ninguno')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (1, N'Acetaminofén 500mg', N'Analgésicos', 1200, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (2, N'Ibuprofeno 400mg', N'Analgésicos', 1500, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (3, N'Diclofenaco 50mg', N'Analgésicos', 1800, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (4, N'Amoxicilina 500mg', N'Antibióticos', 3500, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (5, N'Azitromicina 500mg', N'Antibióticos', 4200, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (6, N'Ciprofloxacino 500mg', N'Antibióticos', 3900, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (7, N'Loratadina 10mg', N'Antialérgicos', 1600, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (8, N'Cetirizina 10mg', N'Antialérgicos', 1700, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (9, N'Vitamina C 1g', N'Vitaminas', 2200, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (10, N'Complejo B', N'Vitaminas', 2500, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (11, N'Vitamina D3', N'Vitaminas', 2800, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (12, N'Jarabe para la Tos', N'Antigripales', 2100, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (13, N'Descongestionante Nasal', N'Antigripales', 1900, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (14, N'Paracetamol Pediátrico', N'Antigripales', 1750, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (15, N'Omeprazol 20mg', N'Gastrointestinales', 2300, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (16, N'Ranitidina 150mg', N'Gastrointestinales', 2000, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (17, N'Suero Oral', N'Gastrointestinales', 900, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (18, N'Crema Hidrocortisona', N'Dermatológicos', 2600, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (19, N'Loción de Calamina', N'Dermatológicos', 1800, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (20, N'Protector Solar FPS 50', N'Dermatológicos', 6500, N'No')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (21, N'Losartán 50mg', N'Cardiovasculares', 3200, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (22, N'Atorvastatina 20mg', N'Cardiovasculares', 3800, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (23, N'Enalapril 10mg', N'Cardiovasculares', 2900, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (24, N'Metformina 850mg', N'Cardiovasculares', 2400, N'Sí')
GO
INSERT [dbo].[Medicamentos] ([Medicamento_ID], [Nombre], [Categoria], [Precio_Unitario], [Requiere_Receta]) VALUES (25, N'Ácido Acetilsalicílico 100mg', N'Cardiovasculares', 1400, N'No')
GO
INSERT [dbo].[Sucursales] ([Sucursal_ID], [Nombre], [Provincia], [Encargado]) VALUES (1, N'Sucursal San José', N'San José', N'Marco Solano')
GO
INSERT [dbo].[Sucursales] ([Sucursal_ID], [Nombre], [Provincia], [Encargado]) VALUES (2, N'Sucursal Alajuela', N'Alajuela', N'Diana Castillo')
GO
INSERT [dbo].[Sucursales] ([Sucursal_ID], [Nombre], [Provincia], [Encargado]) VALUES (3, N'Sucursal Cartago', N'Cartago', N'Rodrigo Alfaro')
GO
INSERT [dbo].[Sucursales] ([Sucursal_ID], [Nombre], [Provincia], [Encargado]) VALUES (4, N'Sucursal Heredia', N'Heredia', N'Ivannia Sequeira')
GO
INSERT [dbo].[Sucursales] ([Sucursal_ID], [Nombre], [Provincia], [Encargado]) VALUES (5, N'Sucursal Puntarenas', N'Puntarenas', N'Esteban Chinchilla')
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (1, CAST(N'2026-02-02T00:00:00.000' AS DateTime), 1, 17, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (2, CAST(N'2026-06-14T00:00:00.000' AS DateTime), 2, 55, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (3, CAST(N'2026-03-07T00:00:00.000' AS DateTime), 4, 49, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (4, CAST(N'2026-02-06T00:00:00.000' AS DateTime), 1, 26, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (5, CAST(N'2026-01-07T00:00:00.000' AS DateTime), 4, 51, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (6, CAST(N'2026-01-31T00:00:00.000' AS DateTime), 3, 9, 10, 3, 2500, 7500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (7, CAST(N'2026-03-25T00:00:00.000' AS DateTime), 4, 32, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (8, CAST(N'2026-02-12T00:00:00.000' AS DateTime), 2, 12, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (9, CAST(N'2026-05-21T00:00:00.000' AS DateTime), 1, 39, 23, 3, 2900, 8700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (10, CAST(N'2026-01-15T00:00:00.000' AS DateTime), 1, 25, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (11, CAST(N'2026-04-12T00:00:00.000' AS DateTime), 5, 12, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (12, CAST(N'2026-03-06T00:00:00.000' AS DateTime), 5, 21, 24, 1, 2400, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (13, CAST(N'2026-03-04T00:00:00.000' AS DateTime), 4, 10, 10, 4, 2500, 10000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (14, CAST(N'2026-03-17T00:00:00.000' AS DateTime), 5, 52, 18, 2, 2600, 5200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (15, CAST(N'2026-05-27T00:00:00.000' AS DateTime), 1, 35, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (16, CAST(N'2026-05-11T00:00:00.000' AS DateTime), 5, 48, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (17, CAST(N'2026-03-21T00:00:00.000' AS DateTime), 3, 45, 20, 3, 6500, 19500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (18, CAST(N'2026-05-24T00:00:00.000' AS DateTime), 2, 5, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (19, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 3, 5, 11, 4, 2800, 11200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (20, CAST(N'2026-04-18T00:00:00.000' AS DateTime), 1, 56, 3, 4, 1800, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (21, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 4, 33, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (22, CAST(N'2026-06-24T00:00:00.000' AS DateTime), 4, 31, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (23, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 4, 5, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (24, CAST(N'2026-01-13T00:00:00.000' AS DateTime), 4, 3, 8, 2, 1700, 3400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (25, CAST(N'2026-06-30T00:00:00.000' AS DateTime), 5, 53, 13, 4, 1900, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (26, CAST(N'2026-04-20T00:00:00.000' AS DateTime), 4, 52, 8, 2, 1700, 3400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (27, CAST(N'2026-04-09T00:00:00.000' AS DateTime), 3, 32, 8, 4, 1700, 6800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (28, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 1, 3, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (29, CAST(N'2026-05-06T00:00:00.000' AS DateTime), 3, 46, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (30, CAST(N'2026-04-26T00:00:00.000' AS DateTime), 5, 43, 24, 3, 2400, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (31, CAST(N'2026-06-28T00:00:00.000' AS DateTime), 3, 16, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (32, CAST(N'2026-04-09T00:00:00.000' AS DateTime), 3, 40, 13, 3, 1900, 5700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (33, CAST(N'2026-01-02T00:00:00.000' AS DateTime), 2, 21, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (34, CAST(N'2026-04-11T00:00:00.000' AS DateTime), 2, 6, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (35, CAST(N'2026-01-21T00:00:00.000' AS DateTime), 5, 20, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (36, CAST(N'2026-04-29T00:00:00.000' AS DateTime), 1, 11, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (37, CAST(N'2026-02-22T00:00:00.000' AS DateTime), 3, 24, 21, 3, 3200, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (38, CAST(N'2026-06-24T00:00:00.000' AS DateTime), 2, 17, 3, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (39, CAST(N'2026-03-24T00:00:00.000' AS DateTime), 5, 17, 5, 4, 4200, 16800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (40, CAST(N'2026-05-10T00:00:00.000' AS DateTime), 2, 16, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (41, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 4, 11, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (42, CAST(N'2026-04-13T00:00:00.000' AS DateTime), 4, 30, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (43, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 2, 43, 13, 3, 1900, 5700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (44, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 1, 13, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (45, CAST(N'2026-03-31T00:00:00.000' AS DateTime), 3, 2, 3, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (46, CAST(N'2026-05-29T00:00:00.000' AS DateTime), 1, 26, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (47, CAST(N'2026-06-29T00:00:00.000' AS DateTime), 4, 16, 1, 3, 1200, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (48, CAST(N'2026-02-07T00:00:00.000' AS DateTime), 1, 20, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (49, CAST(N'2026-04-05T00:00:00.000' AS DateTime), 1, 24, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (50, CAST(N'2026-05-27T00:00:00.000' AS DateTime), 4, 34, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (51, CAST(N'2026-02-18T00:00:00.000' AS DateTime), 4, 26, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (52, CAST(N'2026-02-27T00:00:00.000' AS DateTime), 5, 52, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (53, CAST(N'2026-01-05T00:00:00.000' AS DateTime), 5, 5, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (54, CAST(N'2026-06-18T00:00:00.000' AS DateTime), 2, 10, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (55, CAST(N'2026-05-15T00:00:00.000' AS DateTime), 5, 35, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (56, CAST(N'2026-05-01T00:00:00.000' AS DateTime), 3, 10, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (57, CAST(N'2026-04-01T00:00:00.000' AS DateTime), 3, 20, 21, 4, 3200, 12800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (58, CAST(N'2026-01-03T00:00:00.000' AS DateTime), 1, 43, 3, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (59, CAST(N'2026-05-12T00:00:00.000' AS DateTime), 1, 44, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (60, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 3, 4, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (61, CAST(N'2026-05-30T00:00:00.000' AS DateTime), 4, 18, 22, 4, 3800, 15200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (62, CAST(N'2026-04-13T00:00:00.000' AS DateTime), 2, 3, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (63, CAST(N'2026-04-02T00:00:00.000' AS DateTime), 5, 17, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (64, CAST(N'2026-06-26T00:00:00.000' AS DateTime), 2, 47, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (65, CAST(N'2026-01-21T00:00:00.000' AS DateTime), 3, 53, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (66, CAST(N'2026-05-09T00:00:00.000' AS DateTime), 1, 47, 12, 3, 2100, 6300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (67, CAST(N'2026-05-17T00:00:00.000' AS DateTime), 2, 2, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (68, CAST(N'2026-05-07T00:00:00.000' AS DateTime), 4, 11, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (69, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 1, 14, 22, 4, 3800, 15200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (70, CAST(N'2026-06-07T00:00:00.000' AS DateTime), 5, 39, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (71, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 2, 30, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (72, CAST(N'2026-01-03T00:00:00.000' AS DateTime), 3, 12, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (73, CAST(N'2026-06-05T00:00:00.000' AS DateTime), 1, 49, 13, 4, 1900, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (74, CAST(N'2026-02-11T00:00:00.000' AS DateTime), 2, 60, 18, 3, 2600, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (75, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 2, 15, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (76, CAST(N'2026-03-15T00:00:00.000' AS DateTime), 4, 48, 25, 2, 1400, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (77, CAST(N'2026-01-22T00:00:00.000' AS DateTime), 2, 26, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (78, CAST(N'2026-04-01T00:00:00.000' AS DateTime), 5, 43, 12, 3, 2100, 6300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (79, CAST(N'2026-02-03T00:00:00.000' AS DateTime), 1, 59, 14, 3, 1750, 5250)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (80, CAST(N'2026-01-07T00:00:00.000' AS DateTime), 2, 48, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (81, CAST(N'2026-05-17T00:00:00.000' AS DateTime), 5, 24, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (82, CAST(N'2026-02-01T00:00:00.000' AS DateTime), 2, 16, 22, 2, 3800, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (83, CAST(N'2026-06-07T00:00:00.000' AS DateTime), 4, 50, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (84, CAST(N'2026-06-16T00:00:00.000' AS DateTime), 2, 17, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (85, CAST(N'2026-04-07T00:00:00.000' AS DateTime), 2, 32, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (86, CAST(N'2026-01-11T00:00:00.000' AS DateTime), 5, 55, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (87, CAST(N'2026-01-10T00:00:00.000' AS DateTime), 3, 38, 15, 2, 2300, 4600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (88, CAST(N'2026-02-05T00:00:00.000' AS DateTime), 2, 11, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (89, CAST(N'2026-04-11T00:00:00.000' AS DateTime), 1, 1, 25, 4, 1400, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (90, CAST(N'2026-05-29T00:00:00.000' AS DateTime), 3, 37, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (91, CAST(N'2026-05-05T00:00:00.000' AS DateTime), 2, 56, 24, 3, 2400, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (92, CAST(N'2026-05-04T00:00:00.000' AS DateTime), 1, 2, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (93, CAST(N'2026-05-08T00:00:00.000' AS DateTime), 3, 30, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (94, CAST(N'2026-05-25T00:00:00.000' AS DateTime), 4, 39, 23, 4, 2900, 11600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (95, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 3, 49, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (96, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 3, 47, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (97, CAST(N'2026-02-20T00:00:00.000' AS DateTime), 5, 55, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (98, CAST(N'2026-03-20T00:00:00.000' AS DateTime), 2, 41, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (99, CAST(N'2026-03-09T00:00:00.000' AS DateTime), 1, 44, 20, 3, 6500, 19500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (100, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 2, 33, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (101, CAST(N'2026-05-08T00:00:00.000' AS DateTime), 4, 14, 2, 4, 1500, 6000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (102, CAST(N'2026-03-27T00:00:00.000' AS DateTime), 5, 24, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (103, CAST(N'2026-02-06T00:00:00.000' AS DateTime), 3, 4, 9, 4, 2200, 8800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (104, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 1, 8, 25, 3, 1400, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (105, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 5, 2, 24, 1, 2400, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (106, CAST(N'2026-06-02T00:00:00.000' AS DateTime), 4, 32, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (107, CAST(N'2026-05-21T00:00:00.000' AS DateTime), 3, 28, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (108, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 3, 10, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (109, CAST(N'2026-04-24T00:00:00.000' AS DateTime), 4, 47, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (110, CAST(N'2026-02-27T00:00:00.000' AS DateTime), 4, 51, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (111, CAST(N'2026-06-14T00:00:00.000' AS DateTime), 4, 54, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (112, CAST(N'2026-05-30T00:00:00.000' AS DateTime), 1, 23, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (113, CAST(N'2026-02-12T00:00:00.000' AS DateTime), 1, 52, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (114, CAST(N'2026-06-27T00:00:00.000' AS DateTime), 3, 20, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (115, CAST(N'2026-04-27T00:00:00.000' AS DateTime), 2, 13, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (116, CAST(N'2026-06-09T00:00:00.000' AS DateTime), 2, 55, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (117, CAST(N'2026-05-22T00:00:00.000' AS DateTime), 1, 11, 18, 4, 2600, 10400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (118, CAST(N'2026-01-30T00:00:00.000' AS DateTime), 4, 8, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (119, CAST(N'2026-02-22T00:00:00.000' AS DateTime), 2, 35, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (120, CAST(N'2026-03-04T00:00:00.000' AS DateTime), 2, 39, 19, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (121, CAST(N'2026-03-04T00:00:00.000' AS DateTime), 2, 28, 19, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (122, CAST(N'2026-06-28T00:00:00.000' AS DateTime), 1, 26, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (123, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 3, 57, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (124, CAST(N'2026-05-28T00:00:00.000' AS DateTime), 4, 3, 13, 3, 1900, 5700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (125, CAST(N'2026-05-04T00:00:00.000' AS DateTime), 2, 3, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (126, CAST(N'2026-03-07T00:00:00.000' AS DateTime), 4, 47, 9, 3, 2200, 6600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (127, CAST(N'2026-02-11T00:00:00.000' AS DateTime), 3, 22, 12, 4, 2100, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (128, CAST(N'2026-05-06T00:00:00.000' AS DateTime), 3, 25, 10, 1, 2500, 2500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (129, CAST(N'2026-01-30T00:00:00.000' AS DateTime), 3, 38, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (130, CAST(N'2026-03-25T00:00:00.000' AS DateTime), 2, 49, 24, 1, 2400, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (131, CAST(N'2026-03-21T00:00:00.000' AS DateTime), 3, 25, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (132, CAST(N'2026-06-19T00:00:00.000' AS DateTime), 4, 59, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (133, CAST(N'2026-04-06T00:00:00.000' AS DateTime), 4, 33, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (134, CAST(N'2026-06-10T00:00:00.000' AS DateTime), 4, 14, 18, 2, 2600, 5200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (135, CAST(N'2026-02-20T00:00:00.000' AS DateTime), 1, 32, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (136, CAST(N'2026-06-05T00:00:00.000' AS DateTime), 3, 28, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (137, CAST(N'2026-04-19T00:00:00.000' AS DateTime), 5, 13, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (138, CAST(N'2026-02-25T00:00:00.000' AS DateTime), 2, 11, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (139, CAST(N'2026-06-20T00:00:00.000' AS DateTime), 2, 55, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (140, CAST(N'2026-03-05T00:00:00.000' AS DateTime), 3, 34, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (141, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 5, 58, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (142, CAST(N'2026-04-05T00:00:00.000' AS DateTime), 4, 10, 11, 2, 2800, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (143, CAST(N'2026-06-16T00:00:00.000' AS DateTime), 2, 19, 22, 4, 3800, 15200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (144, CAST(N'2026-06-23T00:00:00.000' AS DateTime), 1, 57, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (145, CAST(N'2026-03-19T00:00:00.000' AS DateTime), 3, 36, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (146, CAST(N'2026-04-12T00:00:00.000' AS DateTime), 1, 41, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (147, CAST(N'2026-03-10T00:00:00.000' AS DateTime), 2, 51, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (148, CAST(N'2026-03-01T00:00:00.000' AS DateTime), 1, 56, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (149, CAST(N'2026-04-07T00:00:00.000' AS DateTime), 2, 0, 21, 4, 3200, 12800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (150, CAST(N'2026-06-20T00:00:00.000' AS DateTime), 5, 14, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (151, CAST(N'2026-04-21T00:00:00.000' AS DateTime), 4, 43, 10, 1, 2500, 2500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (152, CAST(N'2026-05-13T00:00:00.000' AS DateTime), 4, 4, 5, 4, 4200, 16800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (153, CAST(N'2026-01-02T00:00:00.000' AS DateTime), 1, 11, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (154, CAST(N'2026-05-02T00:00:00.000' AS DateTime), 1, 5, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (155, CAST(N'2026-01-29T00:00:00.000' AS DateTime), 2, 33, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (156, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 4, 56, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (157, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 4, 47, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (158, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 3, 1, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (159, CAST(N'2026-03-07T00:00:00.000' AS DateTime), 4, 41, 11, 4, 2800, 11200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (160, CAST(N'2026-03-09T00:00:00.000' AS DateTime), 3, 9, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (161, CAST(N'2026-06-16T00:00:00.000' AS DateTime), 3, 14, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (162, CAST(N'2026-01-24T00:00:00.000' AS DateTime), 3, 51, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (163, CAST(N'2026-03-29T00:00:00.000' AS DateTime), 1, 11, 12, 4, 2100, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (164, CAST(N'2026-02-24T00:00:00.000' AS DateTime), 5, 2, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (165, CAST(N'2026-02-14T00:00:00.000' AS DateTime), 3, 37, 22, 3, 3800, 11400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (166, CAST(N'2026-03-01T00:00:00.000' AS DateTime), 2, 55, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (167, CAST(N'2026-02-13T00:00:00.000' AS DateTime), 5, 49, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (168, CAST(N'2026-02-14T00:00:00.000' AS DateTime), 3, 27, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (169, CAST(N'2026-02-25T00:00:00.000' AS DateTime), 4, 25, 10, 4, 2500, 10000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (170, CAST(N'2026-01-11T00:00:00.000' AS DateTime), 2, 20, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (171, CAST(N'2026-03-19T00:00:00.000' AS DateTime), 4, 50, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (172, CAST(N'2026-06-08T00:00:00.000' AS DateTime), 4, 30, 23, 4, 2900, 11600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (173, CAST(N'2026-02-16T00:00:00.000' AS DateTime), 2, 47, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (174, CAST(N'2026-01-13T00:00:00.000' AS DateTime), 4, 59, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (175, CAST(N'2026-05-23T00:00:00.000' AS DateTime), 4, 58, 6, 3, 3900, 11700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (176, CAST(N'2026-01-31T00:00:00.000' AS DateTime), 5, 52, 1, 4, 1200, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (177, CAST(N'2026-01-08T00:00:00.000' AS DateTime), 3, 34, 5, 4, 4200, 16800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (178, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 1, 41, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (179, CAST(N'2026-01-24T00:00:00.000' AS DateTime), 5, 27, 12, 3, 2100, 6300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (180, CAST(N'2026-04-12T00:00:00.000' AS DateTime), 4, 32, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (181, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 5, 20, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (182, CAST(N'2026-03-19T00:00:00.000' AS DateTime), 1, 60, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (183, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 3, 36, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (184, CAST(N'2026-04-11T00:00:00.000' AS DateTime), 5, 48, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (185, CAST(N'2026-05-17T00:00:00.000' AS DateTime), 5, 4, 3, 4, 1800, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (186, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 2, 30, 11, 2, 2800, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (187, CAST(N'2026-03-16T00:00:00.000' AS DateTime), 5, 54, 8, 4, 1700, 6800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (188, CAST(N'2026-05-22T00:00:00.000' AS DateTime), 4, 18, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (189, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 5, 21, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (190, CAST(N'2026-05-31T00:00:00.000' AS DateTime), 4, 35, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (191, CAST(N'2026-06-11T00:00:00.000' AS DateTime), 3, 14, 22, 1, 3800, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (192, CAST(N'2026-05-19T00:00:00.000' AS DateTime), 5, 58, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (193, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 3, 54, 25, 2, 1400, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (194, CAST(N'2026-04-19T00:00:00.000' AS DateTime), 5, 35, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (195, CAST(N'2026-05-09T00:00:00.000' AS DateTime), 3, 6, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (196, CAST(N'2026-06-10T00:00:00.000' AS DateTime), 1, 55, 10, 3, 2500, 7500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (197, CAST(N'2026-01-17T00:00:00.000' AS DateTime), 2, 35, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (198, CAST(N'2026-01-03T00:00:00.000' AS DateTime), 5, 50, 18, 3, 2600, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (199, CAST(N'2026-02-28T00:00:00.000' AS DateTime), 2, 41, 14, 4, 1750, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (200, CAST(N'2026-04-18T00:00:00.000' AS DateTime), 4, 17, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (201, CAST(N'2026-02-16T00:00:00.000' AS DateTime), 4, 13, 1, 4, 1200, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (202, CAST(N'2026-03-16T00:00:00.000' AS DateTime), 4, 27, 7, 4, 1600, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (203, CAST(N'2026-06-18T00:00:00.000' AS DateTime), 3, 60, 24, 4, 2400, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (204, CAST(N'2026-06-20T00:00:00.000' AS DateTime), 4, 32, 10, 3, 2500, 7500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (205, CAST(N'2026-03-01T00:00:00.000' AS DateTime), 1, 43, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (206, CAST(N'2026-04-06T00:00:00.000' AS DateTime), 3, 34, 14, 3, 1750, 5250)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (207, CAST(N'2026-01-15T00:00:00.000' AS DateTime), 3, 44, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (208, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 1, 22, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (209, CAST(N'2026-02-13T00:00:00.000' AS DateTime), 5, 12, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (210, CAST(N'2026-05-15T00:00:00.000' AS DateTime), 5, 6, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (211, CAST(N'2026-06-22T00:00:00.000' AS DateTime), 4, 53, 19, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (212, CAST(N'2026-02-16T00:00:00.000' AS DateTime), 2, 26, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (213, CAST(N'2026-04-29T00:00:00.000' AS DateTime), 1, 11, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (214, CAST(N'2026-05-31T00:00:00.000' AS DateTime), 4, 42, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (215, CAST(N'2026-02-12T00:00:00.000' AS DateTime), 4, 52, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (216, CAST(N'2026-01-31T00:00:00.000' AS DateTime), 2, 42, 17, 1, 900, 900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (217, CAST(N'2026-01-26T00:00:00.000' AS DateTime), 1, 22, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (218, CAST(N'2026-04-08T00:00:00.000' AS DateTime), 3, 36, 13, 4, 1900, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (219, CAST(N'2026-05-03T00:00:00.000' AS DateTime), 3, 6, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (220, CAST(N'2026-01-14T00:00:00.000' AS DateTime), 5, 37, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (221, CAST(N'2026-04-02T00:00:00.000' AS DateTime), 5, 32, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (222, CAST(N'2026-01-26T00:00:00.000' AS DateTime), 4, 26, 14, 4, 1750, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (223, CAST(N'2026-04-26T00:00:00.000' AS DateTime), 4, 49, 10, 3, 2500, 7500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (224, CAST(N'2026-01-15T00:00:00.000' AS DateTime), 4, 16, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (225, CAST(N'2026-05-28T00:00:00.000' AS DateTime), 3, 16, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (226, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 5, 51, 18, 2, 2600, 5200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (227, CAST(N'2026-03-01T00:00:00.000' AS DateTime), 4, 25, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (228, CAST(N'2026-03-22T00:00:00.000' AS DateTime), 3, 54, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (229, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 4, 2, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (230, CAST(N'2026-03-12T00:00:00.000' AS DateTime), 1, 43, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (231, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 4, 21, 14, 2, 1750, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (232, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 2, 34, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (233, CAST(N'2026-02-05T00:00:00.000' AS DateTime), 2, 35, 24, 1, 2400, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (234, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 3, 41, 13, 3, 1900, 5700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (235, CAST(N'2026-05-21T00:00:00.000' AS DateTime), 5, 26, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (236, CAST(N'2026-05-13T00:00:00.000' AS DateTime), 2, 6, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (237, CAST(N'2026-05-07T00:00:00.000' AS DateTime), 2, 27, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (238, CAST(N'2026-03-12T00:00:00.000' AS DateTime), 2, 2, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (239, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 1, 22, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (240, CAST(N'2026-06-03T00:00:00.000' AS DateTime), 2, 37, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (241, CAST(N'2026-03-14T00:00:00.000' AS DateTime), 1, 53, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (242, CAST(N'2026-01-10T00:00:00.000' AS DateTime), 2, 59, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (243, CAST(N'2026-04-19T00:00:00.000' AS DateTime), 3, 4, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (244, CAST(N'2026-06-17T00:00:00.000' AS DateTime), 3, 2, 1, 3, 1200, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (245, CAST(N'2026-02-02T00:00:00.000' AS DateTime), 1, 32, 18, 3, 2600, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (246, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 3, 46, 15, 4, 2300, 9200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (247, CAST(N'2026-01-21T00:00:00.000' AS DateTime), 5, 55, 9, 4, 2200, 8800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (248, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 1, 17, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (249, CAST(N'2026-03-20T00:00:00.000' AS DateTime), 0, 47, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (250, CAST(N'2026-06-02T00:00:00.000' AS DateTime), 2, 37, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (251, CAST(N'2026-05-11T00:00:00.000' AS DateTime), 2, 25, 20, 3, 6500, 19500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (252, CAST(N'2026-02-27T00:00:00.000' AS DateTime), 1, 6, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (253, CAST(N'2026-06-27T00:00:00.000' AS DateTime), 1, 51, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (254, CAST(N'2026-04-08T00:00:00.000' AS DateTime), 4, 31, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (255, CAST(N'2026-05-05T00:00:00.000' AS DateTime), 3, 16, 18, 4, 2600, 10400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (256, CAST(N'2026-03-28T00:00:00.000' AS DateTime), 2, 1, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (257, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 4, 38, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (258, CAST(N'2026-05-16T00:00:00.000' AS DateTime), 1, 31, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (259, CAST(N'2026-02-06T00:00:00.000' AS DateTime), 2, 17, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (260, CAST(N'2026-06-14T00:00:00.000' AS DateTime), 5, 15, 16, 4, 2000, 8000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (261, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 2, 13, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (262, CAST(N'2026-03-22T00:00:00.000' AS DateTime), 1, 56, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (263, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 3, 19, 14, 4, 1750, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (264, CAST(N'2026-03-13T00:00:00.000' AS DateTime), 3, 24, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (265, CAST(N'2026-02-23T00:00:00.000' AS DateTime), 5, 12, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (266, CAST(N'2026-01-09T00:00:00.000' AS DateTime), 3, 16, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (267, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 5, 37, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (268, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 5, 21, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (269, CAST(N'2026-05-22T00:00:00.000' AS DateTime), 1, 48, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (270, CAST(N'2026-05-27T00:00:00.000' AS DateTime), 1, 52, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (271, CAST(N'2026-05-07T00:00:00.000' AS DateTime), 4, 30, 17, 1, 900, 900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (272, CAST(N'2026-05-13T00:00:00.000' AS DateTime), 4, 28, 22, 4, 3800, 15200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (273, CAST(N'2026-02-28T00:00:00.000' AS DateTime), 2, 34, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (274, CAST(N'2026-01-11T00:00:00.000' AS DateTime), 3, 31, 4, 3, 3500, 10500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (275, CAST(N'2026-05-09T00:00:00.000' AS DateTime), 4, 21, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (276, CAST(N'2026-02-01T00:00:00.000' AS DateTime), 3, 58, 1, 2, 1200, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (277, CAST(N'2026-03-05T00:00:00.000' AS DateTime), 3, 31, 22, 1, 3800, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (278, CAST(N'2026-01-18T00:00:00.000' AS DateTime), 3, 22, 15, 4, 2300, 9200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (279, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 3, 29, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (280, CAST(N'2026-04-22T00:00:00.000' AS DateTime), 3, 45, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (281, CAST(N'2026-06-16T00:00:00.000' AS DateTime), 5, 12, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (282, CAST(N'2026-06-06T00:00:00.000' AS DateTime), 4, 56, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (283, CAST(N'2026-04-07T00:00:00.000' AS DateTime), 2, 5, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (284, CAST(N'2026-04-25T00:00:00.000' AS DateTime), 5, 55, 10, 3, 2500, 7500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (285, CAST(N'2026-05-02T00:00:00.000' AS DateTime), 4, 21, 3, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (286, CAST(N'2026-04-07T00:00:00.000' AS DateTime), 3, 37, 20, 1, 6500, 6500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (287, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 1, 51, 11, 2, 2800, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (288, CAST(N'2026-03-18T00:00:00.000' AS DateTime), 5, 51, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (289, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 1, 12, 22, 1, 3800, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (290, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 3, 29, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (291, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 1, 2, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (292, CAST(N'2026-06-27T00:00:00.000' AS DateTime), 4, 5, 20, 4, 6500, 26000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (293, CAST(N'2026-04-12T00:00:00.000' AS DateTime), 2, 40, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (294, CAST(N'2026-04-24T00:00:00.000' AS DateTime), 1, 37, 3, 4, 1800, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (295, CAST(N'2026-05-06T00:00:00.000' AS DateTime), 4, 40, 2, 1, 1500, 1500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (296, CAST(N'2026-05-04T00:00:00.000' AS DateTime), 4, 58, 19, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (297, CAST(N'2026-02-05T00:00:00.000' AS DateTime), 1, 4, 19, 4, 1800, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (298, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 3, 9, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (299, CAST(N'2026-03-21T00:00:00.000' AS DateTime), 5, 59, 21, 3, 3200, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (300, CAST(N'2026-01-25T00:00:00.000' AS DateTime), 3, 12, 14, 2, 1750, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (301, CAST(N'2026-04-12T00:00:00.000' AS DateTime), 1, 46, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (302, CAST(N'2026-05-24T00:00:00.000' AS DateTime), 5, 29, 14, 2, 1750, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (303, CAST(N'2026-06-14T00:00:00.000' AS DateTime), 1, 28, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (304, CAST(N'2026-02-03T00:00:00.000' AS DateTime), 3, 58, 16, 4, 2000, 8000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (305, CAST(N'2026-06-26T00:00:00.000' AS DateTime), 4, 55, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (306, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 5, 23, 13, 4, 1900, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (307, CAST(N'2026-06-11T00:00:00.000' AS DateTime), 5, 59, 3, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (308, CAST(N'2026-01-10T00:00:00.000' AS DateTime), 3, 15, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (309, CAST(N'2026-04-19T00:00:00.000' AS DateTime), 1, 55, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (310, CAST(N'2026-02-09T00:00:00.000' AS DateTime), 3, 36, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (311, CAST(N'2026-06-27T00:00:00.000' AS DateTime), 2, 52, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (312, CAST(N'2026-02-01T00:00:00.000' AS DateTime), 4, 26, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (313, CAST(N'2026-03-31T00:00:00.000' AS DateTime), 1, 13, 5, 4, 4200, 16800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (314, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 2, 30, 21, 3, 3200, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (315, CAST(N'2026-04-25T00:00:00.000' AS DateTime), 5, 8, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (316, CAST(N'2026-05-25T00:00:00.000' AS DateTime), 5, 11, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (317, CAST(N'2026-04-03T00:00:00.000' AS DateTime), 1, 28, 3, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (318, CAST(N'2026-04-06T00:00:00.000' AS DateTime), 3, 58, 3, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (319, CAST(N'2026-04-04T00:00:00.000' AS DateTime), 2, 39, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (320, CAST(N'2026-03-25T00:00:00.000' AS DateTime), 2, 31, 10, 1, 2500, 2500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (321, CAST(N'2026-03-20T00:00:00.000' AS DateTime), 2, 28, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (322, CAST(N'2026-04-21T00:00:00.000' AS DateTime), 5, 27, 1, 4, 1200, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (323, CAST(N'2026-03-12T00:00:00.000' AS DateTime), 5, 18, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (324, CAST(N'2026-06-07T00:00:00.000' AS DateTime), 4, 35, 15, 4, 2300, 9200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (325, CAST(N'2026-02-10T00:00:00.000' AS DateTime), 2, 6, 15, 2, 2300, 4600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (326, CAST(N'2026-04-04T00:00:00.000' AS DateTime), 4, 8, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (327, CAST(N'2026-06-08T00:00:00.000' AS DateTime), 1, 18, 7, 1, 1600, 1600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (328, CAST(N'2026-06-22T00:00:00.000' AS DateTime), 1, 5, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (329, CAST(N'2026-06-14T00:00:00.000' AS DateTime), 5, 22, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (330, CAST(N'2026-01-26T00:00:00.000' AS DateTime), 5, 53, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (331, CAST(N'2026-05-11T00:00:00.000' AS DateTime), 5, 33, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (332, CAST(N'2026-03-18T00:00:00.000' AS DateTime), 5, 52, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (333, CAST(N'2026-04-02T00:00:00.000' AS DateTime), 5, 41, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (334, CAST(N'2026-04-22T00:00:00.000' AS DateTime), 1, 54, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (335, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 4, 52, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (336, CAST(N'2026-02-04T00:00:00.000' AS DateTime), 3, 14, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (337, CAST(N'2026-02-05T00:00:00.000' AS DateTime), 2, 20, 12, 4, 2100, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (338, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 5, 25, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (339, CAST(N'2026-01-08T00:00:00.000' AS DateTime), 5, 8, 8, 2, 1700, 3400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (340, CAST(N'2026-05-26T00:00:00.000' AS DateTime), 1, 29, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (341, CAST(N'2026-02-11T00:00:00.000' AS DateTime), 3, 30, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (342, CAST(N'2026-05-30T00:00:00.000' AS DateTime), 5, 43, 25, 2, 1400, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (343, CAST(N'2026-02-15T00:00:00.000' AS DateTime), 1, 24, 2, 3, 1500, 4500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (344, CAST(N'2026-01-12T00:00:00.000' AS DateTime), 4, 41, 1, 3, 1200, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (345, CAST(N'2026-02-03T00:00:00.000' AS DateTime), 1, 43, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (346, CAST(N'2026-06-29T00:00:00.000' AS DateTime), 3, 19, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (347, CAST(N'2026-05-19T00:00:00.000' AS DateTime), 2, 45, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (348, CAST(N'2026-03-12T00:00:00.000' AS DateTime), 3, 43, 13, 4, 1900, 7600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (349, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 1, 24, 1, 3, 1200, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (350, CAST(N'2026-06-26T00:00:00.000' AS DateTime), 4, 30, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (351, CAST(N'2026-06-03T00:00:00.000' AS DateTime), 5, 19, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (352, CAST(N'2026-03-24T00:00:00.000' AS DateTime), 1, 59, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (353, CAST(N'2026-04-30T00:00:00.000' AS DateTime), 3, 26, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (354, CAST(N'2026-01-17T00:00:00.000' AS DateTime), 2, 2, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (355, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 1, 32, 23, 4, 2900, 11600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (356, CAST(N'2026-04-27T00:00:00.000' AS DateTime), 5, 20, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (357, CAST(N'2026-04-14T00:00:00.000' AS DateTime), 4, 43, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (358, CAST(N'2026-06-08T00:00:00.000' AS DateTime), 1, 37, 7, 3, 1600, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (359, CAST(N'2026-06-01T00:00:00.000' AS DateTime), 1, 40, 8, 2, 1700, 3400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (360, CAST(N'2026-04-01T00:00:00.000' AS DateTime), 2, 15, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (361, CAST(N'2026-01-09T00:00:00.000' AS DateTime), 1, 27, 8, 4, 1700, 6800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (362, CAST(N'2026-04-07T00:00:00.000' AS DateTime), 4, 2, 8, 2, 1700, 3400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (363, CAST(N'2026-05-12T00:00:00.000' AS DateTime), 4, 52, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (364, CAST(N'2026-05-20T00:00:00.000' AS DateTime), 1, 30, 14, 3, 1750, 5250)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (365, CAST(N'2026-03-01T00:00:00.000' AS DateTime), 1, 35, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (366, CAST(N'2026-01-30T00:00:00.000' AS DateTime), 4, 60, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (367, CAST(N'2026-01-21T00:00:00.000' AS DateTime), 5, 32, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (368, CAST(N'2026-01-01T00:00:00.000' AS DateTime), 3, 49, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (369, CAST(N'2026-02-27T00:00:00.000' AS DateTime), 5, 48, 5, 1, 4200, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (370, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 3, 20, 22, 4, 3800, 15200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (371, CAST(N'2026-05-15T00:00:00.000' AS DateTime), 4, 15, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (372, CAST(N'2026-01-02T00:00:00.000' AS DateTime), 5, 52, 14, 2, 1750, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (373, CAST(N'2026-05-06T00:00:00.000' AS DateTime), 5, 31, 15, 3, 2300, 6900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (374, CAST(N'2026-02-25T00:00:00.000' AS DateTime), 5, 37, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (375, CAST(N'2026-06-20T00:00:00.000' AS DateTime), 3, 18, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (376, CAST(N'2026-03-29T00:00:00.000' AS DateTime), 5, 36, 16, 1, 2000, 2000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (377, CAST(N'2026-02-07T00:00:00.000' AS DateTime), 2, 38, 11, 3, 2800, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (378, CAST(N'2026-01-22T00:00:00.000' AS DateTime), 3, 20, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (379, CAST(N'2026-03-18T00:00:00.000' AS DateTime), 5, 51, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (380, CAST(N'2026-01-23T00:00:00.000' AS DateTime), 5, 59, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (381, CAST(N'2026-06-12T00:00:00.000' AS DateTime), 3, 32, 15, 2, 2300, 4600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (382, CAST(N'2026-06-08T00:00:00.000' AS DateTime), 5, 2, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (383, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 4, 2, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (384, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 1, 41, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (385, CAST(N'2026-06-05T00:00:00.000' AS DateTime), 4, 53, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (386, CAST(N'2026-02-15T00:00:00.000' AS DateTime), 4, 4, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (387, CAST(N'2026-05-16T00:00:00.000' AS DateTime), 3, 6, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (388, CAST(N'2026-03-30T00:00:00.000' AS DateTime), 3, 50, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (389, CAST(N'2026-01-13T00:00:00.000' AS DateTime), 2, 4, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (390, CAST(N'2026-04-28T00:00:00.000' AS DateTime), 5, 23, 3, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (391, CAST(N'2026-03-06T00:00:00.000' AS DateTime), 3, 45, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (392, CAST(N'2026-01-20T00:00:00.000' AS DateTime), 2, 30, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (393, CAST(N'2026-05-23T00:00:00.000' AS DateTime), 1, 19, 14, 1, 1750, 1750)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (394, CAST(N'2026-04-06T00:00:00.000' AS DateTime), 1, 48, 5, 2, 4200, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (395, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 1, 49, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (396, CAST(N'2026-01-12T00:00:00.000' AS DateTime), 2, 36, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (397, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 1, 32, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (398, CAST(N'2026-06-29T00:00:00.000' AS DateTime), 4, 53, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (399, CAST(N'2026-04-10T00:00:00.000' AS DateTime), 5, 51, 22, 3, 3800, 11400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (400, CAST(N'2026-02-19T00:00:00.000' AS DateTime), 3, 35, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (401, CAST(N'2026-01-07T00:00:00.000' AS DateTime), 1, 5, 17, 1, 900, 900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (402, CAST(N'2026-01-14T00:00:00.000' AS DateTime), 4, 19, 15, 3, 2300, 6900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (403, CAST(N'2026-02-13T00:00:00.000' AS DateTime), 4, 50, 25, 3, 1400, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (404, CAST(N'2026-02-09T00:00:00.000' AS DateTime), 1, 29, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (405, CAST(N'2026-05-15T00:00:00.000' AS DateTime), 4, 49, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (406, CAST(N'2026-05-10T00:00:00.000' AS DateTime), 4, 21, 21, 1, 3200, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (407, CAST(N'2026-02-07T00:00:00.000' AS DateTime), 5, 30, 21, 3, 3200, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (408, CAST(N'2026-04-17T00:00:00.000' AS DateTime), 1, 4, 4, 1, 3500, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (409, CAST(N'2026-03-12T00:00:00.000' AS DateTime), 1, 47, 20, 2, 6500, 13000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (410, CAST(N'2026-02-04T00:00:00.000' AS DateTime), 1, 42, 18, 4, 2600, 10400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (411, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 4, 6, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (412, CAST(N'2026-02-02T00:00:00.000' AS DateTime), 2, 55, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (413, CAST(N'2026-02-16T00:00:00.000' AS DateTime), 3, 7, 19, 1, 1800, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (414, CAST(N'2026-02-10T00:00:00.000' AS DateTime), 5, 53, 12, 1, 2100, 2100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (415, CAST(N'2026-06-05T00:00:00.000' AS DateTime), 2, 2, 22, 1, 3800, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (416, CAST(N'2026-04-06T00:00:00.000' AS DateTime), 5, 39, 11, 4, 2800, 11200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (417, CAST(N'2026-06-10T00:00:00.000' AS DateTime), 1, 60, 14, 2, 1750, 3500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (418, CAST(N'2026-05-12T00:00:00.000' AS DateTime), 3, 2, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (419, CAST(N'2026-05-27T00:00:00.000' AS DateTime), 1, 48, 24, 1, 2400, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (420, CAST(N'2026-01-29T00:00:00.000' AS DateTime), 2, 12, 11, 2, 2800, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (421, CAST(N'2026-02-18T00:00:00.000' AS DateTime), 4, 60, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (422, CAST(N'2026-06-22T00:00:00.000' AS DateTime), 2, 51, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (423, CAST(N'2026-03-09T00:00:00.000' AS DateTime), 4, 24, 5, 3, 4200, 12600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (424, CAST(N'2026-04-14T00:00:00.000' AS DateTime), 5, 54, 5, 2, 4200, 8400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (425, CAST(N'2026-06-03T00:00:00.000' AS DateTime), 1, 23, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (426, CAST(N'2026-05-29T00:00:00.000' AS DateTime), 4, 39, 15, 2, 2300, 4600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (427, CAST(N'2026-02-03T00:00:00.000' AS DateTime), 2, 35, 24, 3, 2400, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (428, CAST(N'2026-02-18T00:00:00.000' AS DateTime), 1, 21, 8, 1, 1700, 1700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (429, CAST(N'2026-04-27T00:00:00.000' AS DateTime), 4, 42, 8, 4, 1700, 6800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (430, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 2, 29, 24, 4, 2400, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (431, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 5, 37, 21, 4, 3200, 12800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (432, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 1, 14, 15, 1, 2300, 2300)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (433, CAST(N'2026-02-09T00:00:00.000' AS DateTime), 2, 27, 13, 1, 1900, 1900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (434, CAST(N'2026-03-29T00:00:00.000' AS DateTime), 4, 3, 8, 3, 1700, 5100)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (435, CAST(N'2026-06-10T00:00:00.000' AS DateTime), 1, 48, 11, 4, 2800, 11200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (436, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 3, 18, 19, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (437, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 3, 47, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (438, CAST(N'2026-06-01T00:00:00.000' AS DateTime), 4, 8, 4, 3, 3500, 10500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (439, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 3, 12, 15, 3, 2300, 6900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (440, CAST(N'2026-04-15T00:00:00.000' AS DateTime), 1, 41, 1, 3, 1200, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (441, CAST(N'2026-05-26T00:00:00.000' AS DateTime), 2, 36, 9, 4, 2200, 8800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (442, CAST(N'2026-02-10T00:00:00.000' AS DateTime), 4, 30, 19, 2, 1800, 3600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (443, CAST(N'2026-02-01T00:00:00.000' AS DateTime), 5, 47, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (444, CAST(N'2026-04-21T00:00:00.000' AS DateTime), 5, 56, 24, 3, 2400, 7200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (445, CAST(N'2026-06-30T00:00:00.000' AS DateTime), 5, 43, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (446, CAST(N'2026-06-18T00:00:00.000' AS DateTime), 5, 49, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (447, CAST(N'2026-01-01T00:00:00.000' AS DateTime), 4, 32, 2, 3, 1500, 4500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (448, CAST(N'2026-02-12T00:00:00.000' AS DateTime), 1, 6, 24, 4, 2400, 9600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (449, CAST(N'2026-04-27T00:00:00.000' AS DateTime), 5, 35, 1, 2, 1200, 2400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (450, CAST(N'2026-02-11T00:00:00.000' AS DateTime), 3, 26, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (451, CAST(N'2026-03-23T00:00:00.000' AS DateTime), 5, 36, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (452, CAST(N'2026-02-15T00:00:00.000' AS DateTime), 1, 47, 15, 4, 2300, 9200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (453, CAST(N'2026-05-14T00:00:00.000' AS DateTime), 4, 49, 23, 4, 2900, 11600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (454, CAST(N'2026-04-13T00:00:00.000' AS DateTime), 5, 33, 11, 1, 2800, 2800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (455, CAST(N'2026-01-29T00:00:00.000' AS DateTime), 2, 1, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (456, CAST(N'2026-03-28T00:00:00.000' AS DateTime), 2, 39, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (457, CAST(N'2026-03-15T00:00:00.000' AS DateTime), 3, 11, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (458, CAST(N'2026-06-26T00:00:00.000' AS DateTime), 5, 10, 23, 2, 2900, 5800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (459, CAST(N'2026-01-23T00:00:00.000' AS DateTime), 5, 41, 17, 3, 900, 2700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (460, CAST(N'2026-05-03T00:00:00.000' AS DateTime), 5, 46, 6, 1, 3900, 3900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (461, CAST(N'2026-03-23T00:00:00.000' AS DateTime), 5, 53, 7, 2, 1600, 3200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (462, CAST(N'2026-06-09T00:00:00.000' AS DateTime), 1, 53, 15, 2, 2300, 4600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (463, CAST(N'2026-03-21T00:00:00.000' AS DateTime), 1, 22, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (464, CAST(N'2026-05-05T00:00:00.000' AS DateTime), 5, 25, 9, 1, 2200, 2200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (465, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 5, 46, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (466, CAST(N'2026-01-30T00:00:00.000' AS DateTime), 2, 36, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (467, CAST(N'2026-02-21T00:00:00.000' AS DateTime), 3, 12, 1, 1, 1200, 1200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (468, CAST(N'2026-04-30T00:00:00.000' AS DateTime), 3, 40, 8, 4, 1700, 6800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (469, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 4, 34, 7, 3, 1600, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (470, CAST(N'2026-03-10T00:00:00.000' AS DateTime), 2, 60, 25, 3, 1400, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (471, CAST(N'2026-02-25T00:00:00.000' AS DateTime), 1, 5, 17, 2, 900, 1800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (472, CAST(N'2026-02-16T00:00:00.000' AS DateTime), 3, 41, 13, 2, 1900, 3800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (473, CAST(N'2026-02-02T00:00:00.000' AS DateTime), 2, 12, 23, 3, 2900, 8700)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (474, CAST(N'2026-01-31T00:00:00.000' AS DateTime), 4, 15, 18, 1, 2600, 2600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (475, CAST(N'2026-04-20T00:00:00.000' AS DateTime), 5, 28, 6, 2, 3900, 7800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (476, CAST(N'2026-05-13T00:00:00.000' AS DateTime), 1, 24, 3, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (477, CAST(N'2026-05-29T00:00:00.000' AS DateTime), 2, 46, 6, 4, 3900, 15600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (478, CAST(N'2026-04-23T00:00:00.000' AS DateTime), 3, 2, 10, 2, 2500, 5000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (479, CAST(N'2026-06-19T00:00:00.000' AS DateTime), 3, 4, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (480, CAST(N'2026-03-24T00:00:00.000' AS DateTime), 5, 10, 15, 3, 2300, 6900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (481, CAST(N'2026-04-16T00:00:00.000' AS DateTime), 2, 9, 21, 2, 3200, 6400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (482, CAST(N'2026-03-10T00:00:00.000' AS DateTime), 3, 15, 11, 2, 2800, 5600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (483, CAST(N'2026-02-08T00:00:00.000' AS DateTime), 2, 31, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (484, CAST(N'2026-01-22T00:00:00.000' AS DateTime), 4, 41, 23, 4, 2900, 11600)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (485, CAST(N'2026-01-29T00:00:00.000' AS DateTime), 4, 44, 25, 1, 1400, 1400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (486, CAST(N'2026-05-11T00:00:00.000' AS DateTime), 4, 41, 4, 4, 3500, 14000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (487, CAST(N'2026-01-02T00:00:00.000' AS DateTime), 3, 38, 19, 3, 1800, 5400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (488, CAST(N'2026-01-20T00:00:00.000' AS DateTime), 3, 6, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (489, CAST(N'2026-06-01T00:00:00.000' AS DateTime), 3, 21, 23, 1, 2900, 2900)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (490, CAST(N'2026-01-12T00:00:00.000' AS DateTime), 1, 58, 9, 2, 2200, 4400)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (491, CAST(N'2026-01-19T00:00:00.000' AS DateTime), 1, 31, 10, 1, 2500, 2500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (492, CAST(N'2026-02-24T00:00:00.000' AS DateTime), 5, 35, 2, 3, 1500, 4500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (493, CAST(N'2026-06-15T00:00:00.000' AS DateTime), 1, 35, 20, 3, 6500, 19500)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (494, CAST(N'2026-03-03T00:00:00.000' AS DateTime), 2, 26, 24, 2, 2400, 4800)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (495, CAST(N'2026-03-11T00:00:00.000' AS DateTime), 1, 13, 16, 2, 2000, 4000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (496, CAST(N'2026-02-27T00:00:00.000' AS DateTime), 2, 18, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (497, CAST(N'2026-01-31T00:00:00.000' AS DateTime), 5, 24, 12, 2, 2100, 4200)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (498, CAST(N'2026-06-28T00:00:00.000' AS DateTime), 2, 34, 4, 2, 3500, 7000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (499, CAST(N'2026-06-25T00:00:00.000' AS DateTime), 4, 27, 2, 2, 1500, 3000)
GO
INSERT [dbo].[Ventas] ([Venta_ID], [Fecha], [Sucursal_ID], [Cliente_ID], [Medicamento_ID], [Cantidad], [Precio_Unitario], [Total]) VALUES (500, CAST(N'2026-02-17T00:00:00.000' AS DateTime), 1, 22, 9, 2, 2200, 4400)
GO
USE [master]
GO
ALTER DATABASE [db_farmacia_examen_mod4] SET  READ_WRITE 
GO
