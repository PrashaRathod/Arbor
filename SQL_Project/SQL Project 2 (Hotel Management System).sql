CREATE DATABASE HotelManagement;
Use HotelManagement;


DROP database hotelmanagement; 

create database hotelmangement;

Use hotelmangement;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, City) VALUES
(1,'Amit','Sharma','amit1@gmail.com','9811111111','Mumbai'),
(2,'Rahul','Verma','rahul2@gmail.com','9822222222','Delhi'),
(3,'Neha','Patil','neha3@gmail.com','9833333333','Pune'),
(4,'Sneha','Kulkarni','sneha4@gmail.com','9844444444','Nagpur'),
(5,'Ravi','Gupta','ravi5@gmail.com','9855555555','Chennai'),
(6,'Kunal','Shah','kunal6@gmail.com','9866666666','Surat'),
(7,'Aarti','Mehta','aarti7@gmail.com','9877777777','Mumbai'),
(8,'Vikas','Reddy','vikas8@gmail.com','9888888888','Hyderabad'),
(9,'Pooja','Singh','pooja9@gmail.com','9899999999','Delhi'),
(10,'Aman','Jain','aman10@gmail.com','9900000000','Bangalore'),
(11,'Suresh','Mali','suresh@gmail.com','9000011111','Pune'),
(12,'Rohit','Yadav','rohit@gmail.com','9000011112','Delhi'),
(13,'Kiran','Kale','kiran@gmail.com','9000011113','Nagpur'),
(14,'Anita','Deshmukh','anita@gmail.com','9000011114','Mumbai'),
(15,'Tina','Kapoor','tina@gmail.com','9000011115','Chennai'),
(16,'Arjun','Rathod','arjun@gmail.com','9000011116','Pune'),
(17,'Payal','Naik','payal@gmail.com','9000011117','Goa'),
(18,'Mahesh','Iyer','mahesh@gmail.com','9000011118','Chennai'),
(19,'Sonu','Nigam','sonu@gmail.com','9000011119','Mumbai'),
(20,'Ashok','Pawar','ashok@gmail.com','9000011120','Aurangabad'),
(21,'Meena','Khan','meena@gmail.com','9000011121','Jaipur'),
(22,'Anil','Mishra','anil@gmail.com','9000011122','Delhi'),
(23,'Rekha','Nair','rekha@gmail.com','9000011123','Kochi'),
(24,'Sameer','Joshi','sameer@gmail.com','9000011124','Pune'),
(25,'Aakash','More','aakash@gmail.com','9000011125','Mumbai'),
(26,'Vivek','Bansal','vivek@gmail.com','9000011126','Delhi'),
(27,'Divya','Pillai','divya@gmail.com','9000011127','Chennai'),
(28,'Pratik','Patel','pratik@gmail.com','9000011128','Ahmedabad'),
(29,'Nisha','Patil','nisha@gmail.com','9000011129','Pune'),
(30,'Rahul','Kulkarni','rahulk@gmail.com','9000011130','Nagpur');

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Role VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

INSERT INTO Staff (StaffID, FirstName, LastName, Role, Phone, Email) VALUES
(1,'Rohan','Mehta','Manager','9001111111','rohan@hotel.com'),
(2,'Sonal','Shah','Receptionist','9001111112','sonal@hotel.com'),
(3,'Amit','Patil','Cashier','9001111113','amitp@hotel.com'),
(4,'Neeraj','Sharma','Waiter','9001111114','neeraj@hotel.com'),
(5,'Komal','Verma','Chef','9001111115','komal@hotel.com'),
(6,'Kartik','Iyer','Manager','9001111116','kartik@hotel.com'),
(7,'Priti','Naik','Receptionist','9001111117','priti@hotel.com'),
(8,'Varun','Rao','Waiter','9001111118','varun@hotel.com'),
(9,'Nilesh','Kale','Chef','9001111119','nilesh@hotel.com'),
(10,'Swati','Joshi','Housekeeping','9001111120','swati@hotel.com'),
(11,'Ritu','Gupta','Cashier','9001111121','ritu@hotel.com'),
(12,'Arun','Bansal','Manager','9001111122','arun@hotel.com'),
(13,'Maya','Kapoor','Receptionist','9001111123','maya@hotel.com'),
(14,'Dev','Pawar','Guard','9001111124','dev@hotel.com'),
(15,'Anu','Desai','Waiter','9001111125','anu@hotel.com');

CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY,
    RoomType VARCHAR(50),
    PricePerNight DECIMAL(10,2),
    Capacity INT
);

INSERT INTO Rooms (RoomID, RoomType, PricePerNight, Capacity) VALUES
(1,'Deluxe',4500,2),
(2,'Suite',9000,4),
(3,'Standard',2500,2),
(4,'Family',7000,4),
(5,'Suite',6800,3),
(6,'Standard',2200,1),
(7,'Deluxe',4800,2),
(8,'Suite',6500,3),
(9,'Family',7200,4),
(10,'Suite',6900,3),
(11,'Standard',2800,2),
(12,'Deluxe',5200,3),
(13,'Suite',10000,5),
(14,'Family',7500,4),
(15,'Deluxe',4000,2),
(16,'Standard',2300,1),
(17,'Suite',6700,3),
(18,'Family',7800,4),
(19,'Deluxe',4600,2),
(20,'Suite',7100,3);

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    CustomerID INT,
    RoomID INT,
    StaffID INT,
    CheckInDate DATE,
    CheckOutDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

INSERT INTO Bookings (BookingID, CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, TotalAmount) VALUES
(1,1,2,2,'2024-01-01','2024-01-03',18000),
(2,3,5,1,'2024-01-05','2024-01-08',20400),
(3,4,3,3,'2024-02-01','2024-02-03',5000),
(4,2,10,2,'2024-02-10','2024-02-12',14000),
(5,6,7,1,'2024-03-01','2024-03-04',14400),
(6,7,1,4,'2024-03-05','2024-03-06',4500),
(7,8,9,2,'2024-03-10','2024-03-13',21600),
(8,9,4,3,'2024-03-15','2024-03-17',14000),
(9,10,13,1,'2024-03-20','2024-03-22',20000),
(10,12,6,2,'2024-03-25','2024-03-27',4400),
(11,13,8,3,'2024-04-01','2024-04-04',19500),
(12,14,11,2,'2024-04-05','2024-04-06',2800),
(13,15,12,1,'2024-04-10','2024-04-12',10400),
(14,16,15,3,'2024-04-15','2024-04-17',8000),
(15,17,16,4,'2024-04-18','2024-04-20',4600),
(16,18,18,2,'2024-04-20','2024-04-23',23400),
(17,19,17,1,'2024-04-25','2024-04-27',13400),
(18,20,14,3,'2024-04-28','2024-04-30',15000),
(19,21,19,2,'2024-05-01','2024-05-03',9200),
(20,22,20,1,'2024-05-05','2024-05-07',14200);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    BookingID INT,
    PaymentMethod VARCHAR(50),
    Amount DECIMAL(10,2),
    PaymentDate DATE,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
);

INSERT INTO Payments (PaymentID, BookingID, Amount, PaymentMethod, PaymentDate) VALUES
(1,1,18000,'UPI','2024-01-01'),
(2,2,20400,'Card','2024-01-05'),
(3,3,5000,'Cash','2024-02-01'),
(4,4,14000,'UPI','2024-02-10'),
(5,5,14400,'Online','2024-03-01'),
(6,6,4500,'Cash','2024-03-05'),
(7,7,21600,'Card','2024-03-10'),
(8,8,14000,'UPI','2024-03-15'),
(9,9,20000,'Online','2024-03-20'),
(10,10,4400,'Cash','2024-03-25'),
(11,11,19500,'Card','2024-04-01'),
(12,12,2800,'UPI','2024-04-05'),
(13,13,10400,'Online','2024-04-10'),
(14,14,8000,'Card','2024-04-15'),
(15,15,4600,'UPI','2024-04-18');

SHOW TABLES;

SELECT * FROM Customers;

SELECT * FROM Staff;

SELECT * FROM Rooms;

SELECT * FROM Bookings;

SELECT * FROM Payments;

-- Question - 1] The accounts team wants to check payments made via UPI to measure digital adoption.
SELECT *
FROM Payments
WHERE PaymentMethod = 'UPI';

-- Question - 2] List all unique first names of customers for a duplicate check.
SELECT DISTINCT FirstName
FROM Customers;

-- Question - 3] Delete all rooms with Capacity = 1.
DELETE FROM Rooms
WHERE Capacity = 1;

-- Question - 4] Display each customer’s name and phone number together using CONCAT.
SELECT CONCAT(FirstName, ' ', LastName, ' - ', Phone) AS CustomerContact
FROM Customers;

-- Question - 5] The booking office wants to see bookings where RoomID = 10 to check utilization of a specific room.
SELECT *
FROM Bookings
WHERE RoomID = 10;

-- Question - 6] Identify rooms whose Capacity is greater than the average Capacity of all rooms. (Rooms subquery)
SELECT *
FROM Rooms
WHERE Capacity > (SELECT AVG(Capacity) FROM Rooms);

-- Question - 7] Create a VIEW StaffContact showing Staff FirstName, LastName, Role, and Phone.
CREATE VIEW StaffContact AS
SELECT FirstName, LastName, Role, Phone
FROM Staff;

-- Question - 8] The receptionist wants to offer Suite rooms under ₹7000 to business travelers.
SELECT *
FROM Rooms
WHERE RoomType = 'Suite'
AND PricePerNight < 7000;

-- Question - 9] The admin wants to see email addresses sorted by LastName from the Customers table.
SELECT Email
FROM Customers
ORDER BY LastName;

-- Question - 10] Show staff full names combined into one column.
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Staff;

-- Question - 11] Display all payment details in one line using CONCAT_WS.
SELECT CONCAT_WS(', ', PaymentID, BookingID, Amount, PaymentMethod, PaymentDate)
AS PaymentDetails
FROM Payments;

-- Question - 12] The hotel wants to display the 2 most expensive rooms for VIP guests.
SELECT *
FROM Rooms
ORDER BY PricePerNight DESC
LIMIT 2;

-- Question - 13] Show each BookingID with its CheckIn and CheckOut dates combined.
SELECT BookingID,
CONCAT(CheckInDate, ' to ', CheckOutDate) AS StayPeriod
FROM Bookings;

-- Question - 14] Finance wants to calculate the average Amount per PaymentMethod.
SELECT PaymentMethod, AVG(Amount) AS AverageAmount
FROM Payments
GROUP BY PaymentMethod;

-- Question - 15] The analytics team wants to find the city where average CustomerID is greater than 50.
SELECT City, AVG(CustomerID) AS AvgCustomerID
FROM Customers
GROUP BY City
HAVING AVG(CustomerID) > 50;

-- Question - 16] Find bookings where TotalAmount exceeds the average TotalAmount. (Bookings subquery)
SELECT *
FROM Bookings
WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Bookings);

-- Question - 17] Display the last 2 added rooms from the Rooms table.
SELECT *
FROM Rooms
ORDER BY RoomID DESC
LIMIT 2;

-- Question - 18] Payments where Amount < 1500
SELECT *
FROM Payments
WHERE Amount < 1500;

-- Question - 19] Customers who made more than 5 bookings
SELECT CustomerID, COUNT(*) AS TotalBookings
FROM Bookings
GROUP BY CustomerID
HAVING COUNT(*) > 5;

-- Question - 20] Identify customers who live in the same city. (Self Join)
SELECT c1.CustomerID, c1.FirstName, c2.CustomerID, c2.FirstName, c1.City
FROM Customers c1
JOIN Customers c2
ON c1.City = c2.City AND c1.CustomerID <> c2.CustomerID;

-- Question - 21] Show the total revenue handled by each StaffID.
SELECT StaffID, SUM(TotalAmount) AS TotalRevenue
FROM Bookings
GROUP BY StaffID;

-- Question - 22] Customers from Mumbai
SELECT *
FROM Customers
WHERE City = 'Mumbai';

-- Question - 23] Display the 3 lowest booking amounts.
SELECT TotalAmount
FROM Bookings
ORDER BY TotalAmount ASC
LIMIT 3;

-- Question - 24] Insert 5 new room records
INSERT INTO Rooms (RoomType, PricePerNight, Capacity)
VALUES 
('Suite', 8000, 4),
('Deluxe', 5000, 3),
('Standard', 3000, 2),
('Family', 6000, 5),
('Single', 2000, 1);

-- Question - 25] Show all unique CustomerIDs from bookings.
SELECT DISTINCT CustomerID
FROM Bookings;

-- Question - 26] Trigger to delete payment when booking deleted
CREATE TRIGGER DeletePaymentAfterBooking
AFTER DELETE ON Bookings
FOR EACH ROW
DELETE FROM Payments
WHERE BookingID = OLD.BookingID;

-- Question - 27] Update FirstName of CustomerID = 30 to Rahul
UPDATE Customers
SET FirstName = 'Rahul'
WHERE CustomerID = 30;

-- Question - 28] List all bookings ordered by CheckInDate
SELECT *
FROM Bookings
ORDER BY CheckInDate;

-- Question - 29] Rooms where capacity > 2
SELECT *
FROM Rooms
WHERE Capacity > 2;

-- Question - 30] List staff emails ordered by their roles
SELECT Email
FROM Staff
ORDER BY Role;

-- Question - 31] Display each customer’s full name and city using CONCAT_WS.
SELECT CONCAT_WS(' ', FirstName, LastName, City) AS CustomerCityInfo FROM Customers;

-- Question - 32] Show the first 4 customers’ full names only.
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Customers LIMIT 4;

-- Question - 33] Show each staff’s role with their full name.
SELECT CONCAT(Role, ' - ', FirstName, ' ', LastName) AS StaffRoleName FROM Staff;

-- Question - 34] Find average StaffID per role.
SELECT Role, AVG(StaffID) AS AvgStaffID FROM Staff GROUP BY Role;

-- Question - 35] List all bookings handled by StaffID = 2.
SELECT * FROM Bookings WHERE StaffID = 2;

-- Question - 36] First 3 staff alphabetically by first name.
SELECT * FROM Staff ORDER BY FirstName ASC LIMIT 3;

-- Question - 37] Customers named Amit from Nagpur.
SELECT * FROM Customers WHERE FirstName='Amit' AND City='Nagpur';

-- Question - 38] Unique payment methods descending.
SELECT DISTINCT PaymentMethod FROM Payments ORDER BY PaymentMethod DESC;

-- Question - 39] Insert 5 staff records.
INSERT INTO Staff (FirstName, LastName, Role, Phone, Email) VALUES
('Amit','Shah','Manager','9876543210','amit@hotel.com'),
('Riya','Patel','Receptionist','9988776655','riya@hotel.com'),
('John','Paul','Chef','8877665544','john@hotel.com'),
('Neha','Mehta','Waiter','7788996655','neha@hotel.com'),
('Karan','Singh','Cleaner','6677885544','karan@hotel.com');

-- Question - 40] Bookings after 2024-01-01.
SELECT * FROM Bookings WHERE CheckInDate > '2024-01-01';

-- Question - 41] Customers named Rahul.
SELECT * FROM Customers WHERE FirstName='Rahul';

-- Question - 42] Unique room types.
SELECT DISTINCT RoomType FROM Rooms;

-- Question - 43] Customers who spent more than 50000 total.
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent FROM Bookings GROUP BY CustomerID HAVING SUM(TotalAmount) > 50000;

-- Question - 44] Delete customers in TestCity.
DELETE FROM Customers WHERE City='TestCity';

-- Question - 45] Rooms with same price (self join).
SELECT r1.RoomID, r2.RoomID, r1.PricePerNight FROM Rooms r1 JOIN Rooms r2 ON r1.PricePerNight=r2.PricePerNight AND r1.RoomID<>r2.RoomID;

-- Question - 46] Staff emails ending @tcs.in.
SELECT * FROM Staff WHERE Email LIKE '%@tcs.in';

-- Question - 47] Cities where max CustomerID > 100.
SELECT City, MAX(CustomerID) FROM Customers GROUP BY City HAVING MAX(CustomerID)>100;

-- Question - 48] Unique capacities descending.
SELECT DISTINCT Capacity FROM Rooms ORDER BY Capacity DESC;

-- Question - 49] Staff working as Managers.
SELECT * FROM Staff WHERE Role='Manager';

-- Question - 50] Payment ID, Method, Amount one line.
SELECT CONCAT_WS(', ', PaymentID, PaymentMethod, Amount) AS PaymentDetails FROM Payments;

-- Question - 51] First 4 payments.
SELECT * FROM Payments LIMIT 4;

-- Question - 52] Rooms priced between 2000 and 4000.
SELECT * FROM Rooms WHERE PricePerNight BETWEEN 2000 AND 4000;

-- Question - 53] Bookings ordered by CheckInDate.
SELECT * FROM Bookings ORDER BY CheckInDate;

-- Question - 54] Unique CustomerIDs from bookings.
SELECT DISTINCT CustomerID FROM Bookings;

-- Question - 55] Insert 5 customers.
INSERT INTO Customers (FirstName, LastName, Email, Phone, City) VALUES
('Amit','Khan','amit@example.com','9876543210','Mumbai'),
('Riya','Patil','riya@example.com','9988776655','Delhi'),
('John','Roy','john@example.com','8877665544','Chennai'),
('Neha','Das','neha@example.com','7788996655','Pune'),
('Karan','Jain','karan@example.com','6677885544','Nagpur');

-- Question - 56] Last 2 staff hired.
SELECT * FROM Staff ORDER BY StaffID DESC LIMIT 2;

-- Question - 57] Rooms price higher than max where capacity=2.
SELECT * FROM Rooms WHERE PricePerNight > (SELECT MAX(PricePerNight) FROM Rooms WHERE Capacity=2);

-- Question - 58] Staff not Chef.
SELECT * FROM Staff WHERE Role <> 'Chef';

-- Question - 59] Unique cities descending.
SELECT DISTINCT City FROM Customers ORDER BY City DESC;

-- Question - 60] Phone of Waiter.
SELECT Phone FROM Staff WHERE Role='Waiter';

-- Question - 61] Last 2 bookings.
SELECT * FROM Bookings ORDER BY BookingID DESC LIMIT 2;

-- Question - 62] Customers in Delhi or Chennai.
SELECT * FROM Customers WHERE City IN ('Delhi','Chennai');

-- Question - 63] Rooms not Family.
SELECT * FROM Rooms WHERE RoomType <> 'Family';

-- Question - 64] Staff emails ordered by roles.
SELECT Email FROM Staff ORDER BY Role;

-- Question - 65] All unique payment methods.
SELECT DISTINCT PaymentMethod FROM Payments;

-- Question - 66] Customers with phone starting 98.
SELECT * FROM Customers WHERE Phone LIKE '98%';

-- Question - 67] Three cheapest rooms.
SELECT * FROM Rooms ORDER BY PricePerNight ASC LIMIT 3;

-- Question - 68] Last 2 payments.
SELECT * FROM Payments ORDER BY PaymentID DESC LIMIT 2;

-- Question - 69] Unique customer cities.
SELECT DISTINCT City FROM Customers;

-- Question - 70] Bookings where TotalAmount > 5000.
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question - 71] Staff role with email one column.
SELECT CONCAT(Role, ' - ', Email) AS RoleEmail FROM Staff;

-- Question - 72] First 4 staff full names.
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Staff LIMIT 4;

-- Question - 73] Bookings greater than all of customer 10.
SELECT * FROM Bookings WHERE TotalAmount > ALL(SELECT TotalAmount FROM Bookings WHERE CustomerID=10);

-- Question - 74] Rooms capacity >= 3.
SELECT * FROM Rooms WHERE Capacity >= 3;

-- Question - 75] Suite room type and price.
SELECT RoomType, PricePerNight FROM Rooms WHERE RoomType='Suite';

-- Question - 76] Payments between 2000 and 7000.
SELECT * FROM Payments WHERE Amount BETWEEN 2000 AND 7000;

-- Question - 77] Insert 5 booking records.
INSERT INTO Bookings (CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, TotalAmount) VALUES
(1,2,3,'2024-01-01','2024-01-03',6000),
(2,3,1,'2024-02-01','2024-02-05',10000),
(3,1,2,'2024-03-01','2024-03-04',7000),
(4,4,2,'2024-04-01','2024-04-02',3000),
(5,5,4,'2024-05-01','2024-05-06',15000);

-- Question - 78] Three lowest payments.
SELECT * FROM Payments ORDER BY Amount ASC LIMIT 3;

-- Question - 79] BookingID with TotalAmount using CONCAT.
SELECT CONCAT('Booking ',BookingID,': ',TotalAmount) AS BookingInfo FROM Bookings;

-- Question - 80] Unique RoomIDs descending.
SELECT DISTINCT RoomID FROM Rooms ORDER BY RoomID DESC;

-- Question - 81] RoomType and Price using CONCAT_WS.
SELECT CONCAT_WS(' - ', RoomType, PricePerNight) AS RoomInfo FROM Rooms;

-- Question - 82] Delete bookings handled by StaffID=3.
DELETE FROM Bookings WHERE StaffID=3;

-- Question - 83] FirstName length > 5.
SELECT * FROM Customers WHERE LENGTH(FirstName) > 5;

-- Question - 84] Unique roles.
SELECT DISTINCT Role FROM Staff;

-- Question - 85] Rooms capacity > 2.
SELECT * FROM Rooms WHERE Capacity > 2;

-- Question - 86] Payment ID with Amount CONCAT.
SELECT CONCAT('Payment ',PaymentID,': ',Amount) AS PaymentInfo FROM Payments;

-- Question - 87] All Card payments.
SELECT * FROM Payments WHERE PaymentMethod='Card';

-- Question - 88] Delete customers with @test.com.
DELETE FROM Customers WHERE Email LIKE '%@test.com';

-- Question - 89] Bookings where checkout before 2023-12-31.
SELECT * FROM Bookings WHERE CheckOutDate < '2023-12-31';

-- Question - 90] Rooms capacity = 2.
SELECT * FROM Rooms WHERE Capacity=2;

-- Question - 91] Unique capacities descending.
SELECT DISTINCT Capacity FROM Rooms ORDER BY Capacity DESC;

-- Question - 92] Minimum booking TotalAmount.
SELECT MIN(TotalAmount) AS MinAmount FROM Bookings;

-- Question - 93] Rooms by capacity ascending.
SELECT * FROM Rooms ORDER BY Capacity ASC;

-- Question - 94] BookingID with TotalAmount CONCAT.
SELECT CONCAT('Booking ',BookingID,' = ',TotalAmount) AS BookingTotal FROM Bookings;

-- Question - 95] Capacity 4 and price > 6000.
SELECT * FROM Rooms WHERE Capacity=4 AND PricePerNight>6000;

-- Question - 96] Staff full names one column.
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Staff;

-- Question - 97] Bookings TotalAmount > 10000.
SELECT * FROM Bookings WHERE TotalAmount>10000;

-- Question - 98] Payment methods descending.
SELECT DISTINCT PaymentMethod FROM Payments ORDER BY PaymentMethod DESC;

-- Question - 99] Staff sharing same role (self join).
SELECT s1.FirstName,s2.FirstName,s1.Role FROM Staff s1 JOIN Staff s2 ON s1.Role=s2.Role AND s1.StaffID<>s2.StaffID;

-- Question - 100] Customer name and TotalAmount via join.
SELECT c.FirstName,c.LastName,b.TotalAmount FROM Customers c JOIN Bookings b ON c.CustomerID=b.CustomerID;

-- Question - 101] First 4 bookings only.
SELECT * FROM Bookings LIMIT 4;

-- Question - 102] Unique staff first names.
SELECT DISTINCT FirstName FROM Staff;

-- Question - 103] Insert 5 new rooms.
INSERT INTO Rooms (RoomType, PricePerNight, Capacity) VALUES
('Suite',9000,4),
('Deluxe',6000,3),
('Standard',3500,2),
('Family',7000,5),
('Single',1800,1);

-- Question - 104] Customer full name and city CONCAT_WS.
SELECT CONCAT_WS(' ', FirstName, LastName, City) AS FullInfo FROM Customers;

-- Question - 105] Unique cities descending.
SELECT DISTINCT City FROM Customers ORDER BY City DESC;

-- Question - 106] Cities where max CustomerID > 100. than 100.
SELECT City, MAX(CustomerID) FROM Customers GROUP BY City HAVING MAX(CustomerID) > 100;

-- Question 107
SELECT * FROM Staff WHERE FirstName = 'Priya';

-- Question 108
SELECT * FROM Staff ORDER BY StaffID DESC LIMIT 2;

-- Question 109
CREATE VIEW BookingSummary AS SELECT BookingID, CustomerID, RoomID, TotalAmount FROM Bookings;

-- Question 110
SELECT DISTINCT RoomID FROM Rooms ORDER BY RoomID DESC;

-- Question 111
SELECT Role, CONCAT(FirstName,' ',LastName) AS FullName FROM Staff;

-- Question 112
SELECT * FROM Rooms WHERE RoomType='Suite' AND PricePerNight < 7000;

-- Question 113
SELECT * FROM Staff ORDER BY FirstName ASC LIMIT 3;

-- Question 114
SELECT * FROM Bookings ORDER BY CheckInDate;

-- Question 115
SELECT DISTINCT StaffID FROM Bookings;

-- Question 116
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Customers LIMIT 4;

-- Question 117
SELECT DISTINCT RoomType FROM Rooms;

-- Question 118
SELECT Phone FROM Staff WHERE Role='Waiter';

-- Question 119
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question 120
UPDATE Staff SET Role='Senior Manager' WHERE StaffID=12;

-- Question 121
SELECT * FROM Staff WHERE Role='Manager';

-- Question 122
SELECT * FROM Customers ORDER BY CustomerID DESC LIMIT 2;

-- Question 123
SELECT BookingID, CONCAT('Total = ',TotalAmount) AS Detail FROM Bookings;

-- Question 124
INSERT INTO Staff (FirstName,LastName,Role,Phone,Email) VALUES 
('Amit','Kumar','Chef','9876543210','amit@mail.com'),
('Riya','Shah','Manager','9876500001','riya@mail.com'),
('Karan','Patil','Waiter','9876500002','karan@mail.com'),
('Sneha','Naik','Receptionist','9876500003','sneha@mail.com'),
('Vijay','Shetty','Housekeeping','9876500004','vijay@mail.com');

-- Question 125
SELECT RoomType,PricePerNight FROM Rooms WHERE RoomType='Suite';

-- Question 126
DELETE FROM Payments WHERE BookingID=15;

-- Question 127
SELECT DISTINCT Capacity FROM Rooms ORDER BY Capacity DESC;

-- Question 128
SELECT * FROM Rooms ORDER BY RoomType ASC LIMIT 4;

-- Question 129
SELECT * FROM Payments WHERE Amount < 1500;

-- Question 130
SELECT BookingID, CONCAT('Amount = ',TotalAmount) FROM Bookings;

-- Question 131
SELECT * FROM Rooms ORDER BY RoomID DESC LIMIT 2;

-- Question 132
SELECT * FROM Customers WHERE FirstName='Amit' AND City='Nagpur';

-- Question 133
INSERT INTO Customers (FirstName,LastName,City,Phone,Email) VALUES
('Rohit','Patil','Pune','9999911111','r1@mail.com'),
('Sneha','Joshi','Mumbai','9999922222','r2@mail.com'),
('Aman','Shah','Delhi','9999933333','r3@mail.com'),
('Meera','Kapoor','Pune','9999944444','r4@mail.com'),
('Vivek','Nair','Mumbai','9999955555','r5@mail.com');

-- Question 134
SELECT CONCAT(FirstName,' ',LastName) AS FullName FROM Staff;

-- Question 135
SELECT CONCAT_WS(',',RoomID,RoomType,PricePerNight,Capacity) FROM Rooms;

-- Question 136
SELECT CONCAT(FirstName,' ',LastName) AS Name, Phone FROM Customers;

-- Question 137
SELECT CONCAT_WS(',',PaymentID,BookingID,Amount,PaymentMethod,PaymentDate) FROM Payments;

-- Question 138
SELECT * FROM Bookings ORDER BY BookingID DESC LIMIT 2;

-- Question 139
SELECT * FROM Payments ORDER BY PaymentDate;

-- Question 140
SELECT * FROM Payments ORDER BY Amount DESC LIMIT 2;

-- Question 141
SELECT * FROM Customers WHERE FirstName='Rahul';

-- Question 142
SELECT CONCAT(PaymentID,' - ',PaymentMethod) AS PaymentDetail FROM Payments;

-- Question 143
SELECT PaymentMethod, COUNT(*) FROM Payments GROUP BY PaymentMethod HAVING COUNT(*)>5;

-- Question 144
SELECT * FROM Rooms ORDER BY PricePerNight DESC LIMIT 2;

-- Question 145
SELECT CONCAT_WS(' - ',RoomType,PricePerNight) FROM Rooms;

-- Question 146
SELECT * FROM Staff ORDER BY FirstName LIMIT 3;

-- Question 147
SELECT * FROM Bookings WHERE StaffID=2;

-- Question 148
SELECT City FROM Customers GROUP BY City HAVING AVG(CustomerID) > 50;

-- Question 149
SELECT * FROM Rooms ORDER BY PricePerNight DESC LIMIT 2;

-- Question 150
SELECT DISTINCT FirstName FROM Customers;

-- Question 151
SELECT DISTINCT Role FROM Staff ORDER BY Role DESC;

-- Question 152
SELECT * FROM Rooms WHERE Capacity > (SELECT AVG(Capacity) FROM Rooms);

-- Question 153
SELECT * FROM Rooms ORDER BY Capacity ASC;

-- Question 154
SELECT * FROM Payments LIMIT 4;

-- Question 155
SELECT CONCAT_WS(' - ',PaymentID,PaymentMethod,Amount) FROM Payments;

-- Question 156
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question 157
SELECT * FROM Customers WHERE CustomerID > (SELECT AVG(CustomerID) FROM Customers);

-- Question 158
SELECT * FROM Staff WHERE Role <> 'Chef';

-- Question 159
SELECT * FROM Bookings WHERE TotalAmount > 10000;

-- Question 160
SELECT Role, CONCAT(FirstName,' ',LastName) FROM Staff;

-- Question 161
SELECT A.FirstName,A.Role,B.FirstName AS SameRoleWith FROM Staff A INNER JOIN Staff B ON A.Role=B.Role AND A.StaffID<>B.StaffID;

-- Question 162
SELECT Customers.FirstName, Payments.Amount, Payments.BookingID FROM Customers JOIN Bookings ON Customers.CustomerID=Bookings.CustomerID JOIN Payments ON Bookings.BookingID=Payments.BookingID;

-- Question 163
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question 164
SELECT * FROM Customers WHERE Phone LIKE '98%';

-- Question 165
SELECT A.FirstName,A.City,B.FirstName FROM Customers A INNER JOIN Customers B ON A.City=B.City AND A.CustomerID<>B.CustomerID;

-- Question 166
SELECT * FROM Bookings WHERE CheckOutDate < '2023-12-31';

-- Question 167
SELECT DISTINCT StaffID FROM Bookings;

-- Question 168
CREATE VIEW OnlinePayments AS SELECT * FROM Payments WHERE PaymentMethod='Online';

-- Question 169
SELECT DISTINCT PaymentMethod FROM Payments ORDER BY PaymentMethod DESC;

-- Question 170
SELECT CONCAT(PaymentID,' - ',Amount) FROM Payments;

-- Question 171
SELECT DISTINCT RoomID FROM Rooms ORDER BY RoomID DESC;

-- Question 172
SELECT City FROM Customers GROUP BY City HAVING MAX(CustomerID) > 100;

-- Question 173
SELECT Email FROM Staff ORDER BY Role;

-- Question 174
SELECT * FROM Bookings WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Bookings);

-- Question 175
SELECT * FROM Rooms WHERE PricePerNight > 5000;

-- Question 176
SELECT DISTINCT Capacity FROM Rooms ORDER BY Capacity DESC;

-- Question 177
SELECT * FROM Rooms ORDER BY RoomType ASC LIMIT 4;

-- Question 178
SELECT DISTINCT FirstName FROM Staff;

-- Question 179
SELECT * FROM Rooms WHERE PricePerNight > (SELECT MAX(PricePerNight) FROM Rooms WHERE Capacity=2);

-- Question 180
SELECT DISTINCT City FROM Customers ORDER BY City DESC;

-- Question 181
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question 182
SELECT Payments.PaymentID, Customers.FirstName, Payments.BookingID FROM Payments JOIN Bookings ON Payments.BookingID=Bookings.BookingID JOIN Customers ON Bookings.CustomerID=Customers.CustomerID WHERE PaymentMethod='Credit Card';

-- Question 183
SELECT CONCAT('Booking ',BookingID,' = ',TotalAmount) FROM Bookings;

-- Question 184
SELECT * FROM Bookings WHERE StaffID=2;

-- Question 185
SELECT * FROM Rooms ORDER BY RoomID DESC LIMIT 2;

-- Question 186
SELECT * FROM Rooms WHERE Capacity > 2;

-- Question 187
SELECT * FROM Staff ORDER BY StaffID DESC LIMIT 2;

-- Question 188
SELECT DISTINCT Role FROM Staff;

-- Question 189
SELECT * FROM Payments ORDER BY PaymentID DESC LIMIT 2;

-- Question 190
SELECT * FROM Bookings WHERE CustomerID IN (2,4,6,8);

-- Question 191
SELECT DISTINCT FirstName FROM Customers;

-- Question 192
SELECT * FROM Bookings WHERE TotalAmount > 5000;

-- Question 193
DELETE FROM Payments WHERE Amount < 1000;

-- Question 194
SELECT DISTINCT RoomID FROM Rooms ORDER BY RoomID DESC;

-- Question 195
SELECT CustomerID, COUNT(*) FROM Bookings GROUP BY CustomerID HAVING COUNT(*)>5;

-- Question 196
SELECT * FROM Rooms ORDER BY Capacity ASC;

-- Question 197
SELECT CONCAT('Booking ',BookingID,' = ',TotalAmount) FROM Bookings;

-- Question 198
SELECT * FROM Staff WHERE Role='Manager';

-- Question 199
SELECT * FROM Customers WHERE LENGTH(FirstName) > 5;

-- Question 200
SELECT DISTINCT Capacity FROM Rooms ORDER BY Capacity DESC;

-- Question 201
SELECT A.FirstName,A.Role,B.FirstName FROM Staff A INNER JOIN Staff B ON A.Role=B.Role AND A.StaffID<>B.StaffID;

-- Question 202
SELECT Payments.PaymentID, Customers.FirstName, Payments.BookingID FROM Payments JOIN Bookings ON Payments.BookingID=Bookings.BookingID JOIN Customers ON Bookings.CustomerID=Customers.CustomerID WHERE PaymentMethod='Credit Card';

-- Question 203
SELECT * FROM Payments LIMIT 4;

-- Question 204
SELECT CONCAT_WS(' - ',PaymentID,PaymentMethod,Amount) FROM Payments;

-- Question 205
CREATE VIEW HighValueBookings AS SELECT * FROM Bookings WHERE TotalAmount > 20000;

-- Question 206
CREATE TRIGGER DeletePaymentAfterBookingDelete AFTER DELETE ON Bookings FOR EACH ROW DELETE FROM Payments WHERE BookingID = OLD.BookingID;

-- Question 207
CREATE TRIGGER PreventInvalidBooking BEFORE INSERT ON Bookings FOR EACH ROW IF NEW.CheckOutDate < NEW.CheckInDate THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Check-out date cannot be earlier than check-in date'; END IF;

-- Question 208
CREATE TRIGGER UpdateTotalAmountAfterPayment AFTER INSERT ON Payments FOR EACH ROW UPDATE Bookings SET TotalAmount = TotalAmount + NEW.Amount WHERE BookingID = NEW.BookingID;

