Create Database db_ShoppingMall
GO
/****** Object:  Table [dbo].[Admins]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Admins](
	[AdminID] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](100) NULL,
	[Passwor] [nvarchar](255) NULL,
	[Email] [nvarchar](255) NULL,
	[Status] [nvarchar](50) NULL,
	[Role] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[AdminID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Brands]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Brands](
	[BrandID] [int] IDENTITY(1,1) NOT NULL,
	[BrandName] [nvarchar](50) NULL,
	[BrandImage] [nvarchar](max) NULL,
 CONSTRAINT [PK__Brands__DAD4F3BE20F27CB3] PRIMARY KEY CLUSTERED 
(
	[BrandID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Categories]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](100) NULL,
	[CategoryDetails] [nvarchar](max) NULL,
	[CategoryImage] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[CustomerID] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NULL,
	[Email] [nvarchar](255) NULL,
	[Password] [nvarchar](max) NULL,
	[Phone] [nvarchar](20) NULL,
	[Address] [nvarchar](255) NULL,
	[City] [nvarchar](100) NULL,
	[State] [nvarchar](100) NULL,
	[ZipCode] [nvarchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Feedbacks]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Feedbacks](
	[FeedbackID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerFID] [int] NULL,
	[ProductFID] [int] NULL,
	[FeedbackDate] [datetime] NULL,
	[Rating] [int] NULL,
	[Comments] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[FeedbackID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[OrderDetailID] [int] IDENTITY(1,1) NOT NULL,
	[OrderFID] [int] NULL,
	[ProductFID] [int] NULL,
	[Quantity] [int] NULL,
	[UnitPrice] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[OrderID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerFID] [int] NULL,
	[OrderDate] [datetime] NULL,
	[TotalAmount] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 12/08/2025 9:55:11 am ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductID] [int] IDENTITY(1,1) NOT NULL,
	[ProductName] [nvarchar](255) NULL,
	[BrandFID] [int] NULL,
	[CategoryFID] [int] NULL,
	[Price] [decimal](10, 2) NULL,
	[StockQuantity] [int] NULL,
	[Rating] [int] NULL,
	[Description] [nvarchar](max) NULL,
	[ProductImage] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Brands] ON 
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (1, N'Samsung', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (2, N'Apple', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (3, N'oppo', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (4, N'Motorola Moto', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (5, N'dell', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (6, N'hp', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (7, N'Apple', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (8, N'sony', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (9, N'Audio-Technica', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (10, N'Apple', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (11, N'Samsung', NULL)
GO
INSERT [dbo].[Brands] ([BrandID], [BrandName], [BrandImage]) VALUES (12, N'hp', NULL)
GO
SET IDENTITY_INSERT [dbo].[Brands] OFF
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 
GO
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [CategoryDetails], [CategoryImage]) VALUES (6, N'Smart phones', N'12Mini Gaming Mobile', N'l.jpg')
GO
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [CategoryDetails], [CategoryImage]) VALUES (17, N'Laptops', N'Dell 3108 Chrome Book', N'b.jpg')
GO
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [CategoryDetails], [CategoryImage]) VALUES (18, N'Smart Watches ', N'V20 Ultra ', N'6.jpg')
GO
INSERT [dbo].[Categories] ([CategoryID], [CategoryName], [CategoryDetails], [CategoryImage]) VALUES (19, N'Head Phones', N'P9 Mx PRO Wireless', N'g.jpg')
GO
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Customers] ON 
GO
INSERT [dbo].[Customers] ([CustomerID], [FullName], [Email], [Password], [Phone], [Address], [City], [State], [ZipCode]) VALUES (1, N'Kinza', N'kinzaahsan346@gmail.com', N'123', NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Customers] ([CustomerID], [FullName], [Email], [Password], [Phone], [Address], [City], [State], [ZipCode]) VALUES (2, N'talha', N'talha@gmail.com', N'talha', NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Customers] ([CustomerID], [FullName], [Email], [Password], [Phone], [Address], [City], [State], [ZipCode]) VALUES (3, N'kinza', N'kinza@gmail.com', N'456', NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Customers] ([CustomerID], [FullName], [Email], [Password], [Phone], [Address], [City], [State], [ZipCode]) VALUES (4, N'kinza', N'kinza@gmail.com', N'456', NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[Customers] ([CustomerID], [FullName], [Email], [Password], [Phone], [Address], [City], [State], [ZipCode]) VALUES (5, N'Khurram Shahzad', N'developer.khurramshahzad@gmail.com', N'123', NULL, NULL, NULL, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Customers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] ON 
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (1, 1, 1, 1, CAST(170000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (2, 1, 2, 1, CAST(155000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (3, 2, 1, 1, CAST(170000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (4, 2, 2, 1, CAST(155000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (5, 7, 30, 1, CAST(37000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (6, 8, 1, 1, CAST(170000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderDetails] ([OrderDetailID], [OrderFID], [ProductFID], [Quantity], [UnitPrice]) VALUES (7, 9, 1, 1, CAST(170000.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[OrderDetails] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (1, 1, CAST(N'2025-07-26T16:33:37.467' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (2, 1, CAST(N'2025-07-26T16:33:53.580' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (3, 1, CAST(N'2025-07-26T16:35:35.417' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (4, 1, CAST(N'2025-07-26T16:35:46.377' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (5, 1, CAST(N'2025-07-26T16:36:37.173' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (6, 1, CAST(N'2025-07-26T16:50:16.090' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (7, 1, CAST(N'2025-08-12T08:56:15.543' AS DateTime), CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (8, 1, CAST(N'2025-08-12T09:13:34.067' AS DateTime), CAST(170000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (9, 1, CAST(N'2025-08-12T09:17:24.767' AS DateTime), CAST(170000.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Orders] ([OrderID], [CustomerFID], [OrderDate], [TotalAmount]) VALUES (10, 1, CAST(N'2025-08-12T09:39:45.863' AS DateTime), CAST(325000.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (1, N'Samsung Galaxy S23 ultra', 1, 6, CAST(170000.00 AS Decimal(10, 2)), 9, 5, N'latest mobile 512GB 12GB RAM', N'Galaxy S23 Ultra.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (2, N'Samsung Galaxy S20 FE', 1, 6, CAST(155000.00 AS Decimal(10, 2)), 10, 4, N'latest mobile 5GB 12GB RAM', N'download (1).jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (3, N'Samsung Galaxy C24 ultra ', 1, 6, CAST(150000.00 AS Decimal(10, 2)), 10, 3, N'Smart Phone 6+256GB', N'JPG.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (4, N'Samsung Galaxy S22', 1, 6, CAST(80000.00 AS Decimal(10, 2)), 20, 5, N'8GB RAM', N'd.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (5, N'iPhone', 2, 6, CAST(6000.00 AS Decimal(10, 2)), 20, 5, N'6 Plus', N'3.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (6, N'iPhone', 2, 6, CAST(150000.00 AS Decimal(10, 2)), 20, 4, N'13 Mini Gaming Mobile', N'5.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (7, N'iPhone', 7, 6, CAST(150000.00 AS Decimal(10, 2)), 10, 3, N'14 pro Gaming Mobile', N'4.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (8, N'Motorola Moto', 4, 6, CAST(30000.00 AS Decimal(10, 2)), 20, 5, N'G55 Network 5G SIM', N'm.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (9, N'Motorola Moto', 4, 6, CAST(50000.00 AS Decimal(10, 2)), 20, 5, N'8GB RAM ', N'0.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (10, N'Oppo', 3, 6, CAST(80000.00 AS Decimal(10, 2)), 20, 4, N'Oppo 10 5G Used', N'f.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (11, N'Oppo', 3, 6, CAST(60000.00 AS Decimal(10, 2)), 7, 3, N'Oppo Reno 8Pro 5G Used', N'm.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (12, N'Oppo', 3, 6, CAST(40000.00 AS Decimal(10, 2)), 6, 5, N'Oppo A2 Pro', N'c.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (13, N'Laptop', 6, 17, CAST(80000.00 AS Decimal(10, 2)), 11, 4, N'CORE i5 vPro 7th Gen', N'hp1.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (25, N'Laptop', 7, 17, CAST(50000.00 AS Decimal(10, 2)), 13, 4, N'CORE i6 vPro 8th Gen', N'hp2.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (26, N'Laptop', 6, 17, CAST(80000.00 AS Decimal(10, 2)), 10, 4, N'CORE i5vPro 10th Gen', N'hp31.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (27, N'Laptop', 5, 17, CAST(55000.00 AS Decimal(10, 2)), 15, 4, N'Core i5 8Gb RAM 256 SSD', N'del11.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (28, N'Laptop', 5, 17, CAST(45000.00 AS Decimal(10, 2)), 15, 4, N'Core i5 4Gb RAM ', N'DEL21.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (29, N'Laptop', 5, 17, CAST(85000.00 AS Decimal(10, 2)), 5, 4, N'Core i7 8th Gen', N'dell 31.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (30, N'Laptop', 7, 17, CAST(37000.00 AS Decimal(10, 2)), 5, 3, N'Core I5 8 GB ', N'apple11.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (31, N'Laptop', 7, 17, CAST(70000.00 AS Decimal(10, 2)), 5, 4, N'Core i5 18 Gb', N'apple21.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (32, N'Laptop', 7, 17, CAST(95000.00 AS Decimal(10, 2)), 5, 4, N'Core i7 10 Gen', N'images1.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (33, N'Headphones', 2, 19, CAST(15000.00 AS Decimal(10, 2)), 20, 5, N'PTA approved', N'123.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (34, N'Headphones', 2, 19, CAST(30000.00 AS Decimal(10, 2)), 10, 5, N'PTA approved', N'g1.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (35, N'Headphones', 2, 19, CAST(16000.00 AS Decimal(10, 2)), 15, 4, N' Non PTA approved', N'p9-headphone-500x5001.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (36, N'Smart Watch', 1, 18, CAST(15000.00 AS Decimal(10, 2)), 15, 4, N'Samsung Galaxy Watch 7 4omm L300', N'wa11.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (37, N'Smart Watch', 1, 18, CAST(10000.00 AS Decimal(10, 2)), 10, 4, N'K10 Sim Card and  SD card PTA approved', N'wa31.jpg')
GO
INSERT [dbo].[Products] ([ProductID], [ProductName], [BrandFID], [CategoryFID], [Price], [StockQuantity], [Rating], [Description], [ProductImage]) VALUES (38, N'Smart Watch', 1, 18, CAST(15000.00 AS Decimal(10, 2)), 10, 4, N' PTA approved', N'wa21.jpg')
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
ALTER TABLE [dbo].[Feedbacks] ADD  DEFAULT (getdate()) FOR [FeedbackDate]
GO
ALTER TABLE [dbo].[Feedbacks]  WITH CHECK ADD FOREIGN KEY([CustomerFID])
REFERENCES [dbo].[Customers] ([CustomerID])
GO
ALTER TABLE [dbo].[Feedbacks]  WITH CHECK ADD FOREIGN KEY([ProductFID])
REFERENCES [dbo].[Products] ([ProductID])
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD FOREIGN KEY([OrderFID])
REFERENCES [dbo].[Orders] ([OrderID])
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD FOREIGN KEY([ProductFID])
REFERENCES [dbo].[Products] ([ProductID])
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD FOREIGN KEY([CustomerFID])
REFERENCES [dbo].[Customers] ([CustomerID])
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK__Products__BrandF__4D94879B] FOREIGN KEY([BrandFID])
REFERENCES [dbo].[Brands] ([BrandID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK__Products__BrandF__4D94879B]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD FOREIGN KEY([CategoryFID])
REFERENCES [dbo].[Categories] ([CategoryID])
GO
ALTER TABLE [dbo].[Feedbacks]  WITH CHECK ADD CHECK  (([Rating]>=(1) AND [Rating]<=(5)))
GO
