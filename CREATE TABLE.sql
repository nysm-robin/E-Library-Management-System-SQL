CREATE TABLE Member(
	Member_ID int PRIMARY KEY,
	First_Name nvarchar(100),
	Last_Name nvarchar(100),
	Contact_Number nvarchar(20),
	Birth_Date date,
	Gender nvarchar(10),
	Neighborhood nvarchar(50)
);

CREATE TABLE Clerk(
	Clerk_ID int PRIMARY KEY,
	First_Name nvarchar(100),
	Last_Name nvarchar(100),
	Contact_Number nvarchar(20),
	Birth_Date date,
	Gender nvarchar(10)
);

CREATE TABLE Room(
	Room_ID nvarchar(3) PRIMARY KEY,
	Size nvarchar(50),
	Max_People int
);

CREATE TABLE Category(
	Category_ID int PRIMARY KEY,
	Name nvarchar(50),
	Type nvarchar(50),
	Max_Loan_Duration int,
	Max_Take int,
	Overdue_Charge_Each_Day decimal(20,2),
	Restriction nvarchar(50)
);

CREATE TABLE Supply(
	Barcode nvarchar(13) PRIMARY KEY,
	Category_ID int FOREIGN KEY REFERENCES Category(Category_ID),
	Title nvarchar(255),
	Author nvarchar(200),
	Genre nvarchar(50),
	Producer nvarchar(200),
	Brief_Desc nvarchar(1000),
	Many_Copies int
);

CREATE TABLE Reservation(
	Reservation_ID int PRIMARY KEY,
	Reservation_Date date,
	Member_ID int FOREIGN KEY REFERENCES Member(Member_ID),
	Clerk_ID int FOREIGN KEY REFERENCES Clerk(Clerk_ID),
	Room_ID nvarchar(3) FOREIGN KEY REFERENCES Room(Room_ID),
	Many_People int,
	In_Date date,
	In_Time time,
	Out_Date date,
	Out_Time time,
	Purpose nvarchar(50)
);

CREATE TABLE Loan_Details(
	Loan_ID int PRIMARY KEY,
	Member_ID int FOREIGN KEY REFERENCES Member(Member_ID) NOT NULL,
	Clerk_ID int FOREIGN KEY REFERENCES Clerk(Clerk_ID),
	Loan_Date date
);

CREATE TABLE Return_Details(
	Return_ID int PRIMARY KEY,
	Member_ID int FOREIGN KEY REFERENCES Member(Member_ID),
	Clerk_ID int FOREIGN KEY REFERENCES Clerk(Clerk_ID),
	Return_Date date
);

CREATE TABLE Loan(
	Loan_ID int FOREIGN KEY REFERENCES Loan_Details(Loan_ID) NOT NULL,
	Barcode nvarchar(13) FOREIGN KEY REFERENCES Supply(Barcode) NOT NULL,
	Quantity int NOT NULL,
	Due_Date date
);

CREATE TABLE "Return"(
	Loan_ID int FOREIGN KEY REFERENCES Loan_Details(Loan_ID) NOT NULL,
	Return_ID int FOREIGN KEY REFERENCES Return_Details(Return_ID) NOT NULL,
	Barcode nvarchar(13) FOREIGN KEY REFERENCES Supply(Barcode) NOT NULL,
	Quantity int NOT NULL,
	Long_Overdue int,
	Fine decimal(20,2)
);