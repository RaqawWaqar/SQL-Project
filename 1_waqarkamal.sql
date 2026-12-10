-- =====================================================
-- GROUP 7: VEHICLE RENTAL MANAGEMENT SYSTEM
-- SQL Server / OneCompiler T-SQL
-- =====================================================


-- =====================================================
-- STEP 1: DROP OLD TABLES (IF THEY EXIST)
-- =====================================================

DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS Rental;
DROP TABLE IF EXISTS Vehicle;
DROP TABLE IF EXISTS VehicleCategory;
DROP TABLE IF EXISTS Customer;


-- =====================================================
-- STEP 2: CREATE CUSTOMER TABLE
-- =====================================================
CREATE DATABASE VehicleRentalDB;
USE VehicleRentalDB;


CREATE TABLE Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    LicenseNumber VARCHAR(50) NOT NULL UNIQUE
);


-- =====================================================
-- STEP 3: CREATE VEHICLE CATEGORY TABLE
-- =====================================================

CREATE TABLE VehicleCategory (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE,
    Description VARCHAR(255)
);


-- =====================================================
-- STEP 4: CREATE VEHICLE TABLE
-- =====================================================

CREATE TABLE Vehicle (
    VehicleID INT AUTO_INCREMENT PRIMARY KEY,
    RegistrationNumber VARCHAR(30) NOT NULL UNIQUE,
    Model VARCHAR(100) NOT NULL,
    Brand VARCHAR(100) NOT NULL,
    RentalPrice DECIMAL(10,2) NOT NULL,
    CategoryID INT NOT NULL,

    VehicleStatus VARCHAR(20) NOT NULL
        DEFAULT 'Available',

    FOREIGN KEY (CategoryID)
        REFERENCES VehicleCategory(CategoryID),

    CHECK (RentalPrice > 0),

    CHECK (VehicleStatus IN (
        'Available',
        'Maintenance',
        'Inactive'
    ))
);


-- =====================================================
-- STEP 5: CREATE RENTAL TABLE
-- =====================================================

CREATE TABLE Rental (
    RentalID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    VehicleID INT NOT NULL,

    BookingDate DATETIME
        DEFAULT CURRENT_TIMESTAMP,

    RentalStartDate DATE NOT NULL,
    ExpectedReturnDate DATE NOT NULL,
    ActualReturnDate DATE NULL,

    RentalStatus VARCHAR(20) NOT NULL
        DEFAULT 'Booked',

    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID),

    FOREIGN KEY (VehicleID)
        REFERENCES Vehicle(VehicleID),

    CHECK (
        ExpectedReturnDate >= RentalStartDate
    ),

    CHECK (
        ActualReturnDate IS NULL
        OR ActualReturnDate >= RentalStartDate
    ),

    CHECK (RentalStatus IN (
        'Booked',
        'Ongoing',
        'Returned',
        'Cancelled'
    ))
);


-- =====================================================
-- STEP 6: CREATE PAYMENT TABLE
-- =====================================================

CREATE TABLE Payment (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    RentalID INT NOT NULL,

    PaymentDate DATETIME
        DEFAULT CURRENT_TIMESTAMP,

    Amount DECIMAL(10,2) NOT NULL,

    PaymentMethod VARCHAR(30) NOT NULL,

    PaymentStatus VARCHAR(20) NOT NULL
        DEFAULT 'Pending',

    FOREIGN KEY (RentalID)
        REFERENCES Rental(RentalID),

    CHECK (Amount > 0),

    CHECK (PaymentMethod IN (
        'Cash',
        'Card',
        'Mobile Banking',
        'Bank Transfer'
    )),

    CHECK (PaymentStatus IN (
        'Pending',
        'Paid',
        'Refunded'
    ))
);


-- =====================================================
-- STEP 7: INSERT CUSTOMER DATA
-- =====================================================

INSERT INTO Customer
(CustomerName, Phone, Email, LicenseNumber)
VALUES
('Mahi Ahmed', '01711111111',
 'mahi@gmail.com', 'DL1001'),

('Kabir Hasan', '01822222222',
 'kabir@gmail.com', 'DL1002'),

('Nusrat Jahan', '01933333333',
 'nusrat@gmail.com', 'DL1003'),

('Sakib Hossain', '01644444444',
 'sakib@gmail.com', 'DL1004');


-- =====================================================
-- STEP 8: INSERT VEHICLE CATEGORY DATA
-- =====================================================

INSERT INTO VehicleCategory
(CategoryName, Description)
VALUES
('Car', 'Private cars'),

('SUV', 'Sports utility vehicles'),

('Motorcycle', 'Two-wheeled vehicles'),

('Van', 'Passenger and cargo vans');


-- =====================================================
-- STEP 9: INSERT VEHICLE DATA
-- =====================================================

INSERT INTO Vehicle
(RegistrationNumber, Model, Brand,
 RentalPrice, CategoryID, VehicleStatus)
VALUES
('DHA-1234', 'M5', 'BMW',
 4500, 1, 'Available'),

('DHA-5678', 'E-class', 'Mercedes Benz',
 5000, 1, 'Available'),

('DHA-9012', 'Cayenne', 'Porsche',
 6000, 2, 'Available'),

('DHA-3456', 'R 1250 GS', 'BMW',
 3500, 3, 'Available'),

('DHA-7890', 'Escalade ESV', 'Cadillac',
 6500, 4, 'Maintenance');


-- =====================================================
-- STEP 10: INSERT RENTAL DATA
-- =====================================================

INSERT INTO Rental
(CustomerID, VehicleID, RentalStartDate,
 ExpectedReturnDate, ActualReturnDate, RentalStatus)
VALUES
(1, 1, '2026-11-01', '2026-11-05',
 '2026-11-05', 'Returned'),

(2, 1, '2026-11-10', '2026-11-30',
 NULL, 'Ongoing'),

(3, 2, '2026-11-27', '2026-11-30',
 NULL, 'Booked'),

(1, 3, '2026-11-20', '2026-11-22',
 '2026-11-22', 'Returned'),

(4, 4, '2026-11-15', '2026-11-16',
 '2026-11-16', 'Returned');


-- =====================================================
-- STEP 11: INSERT PAYMENT DATA
-- =====================================================

INSERT INTO Payment
(RentalID, Amount, PaymentMethod, PaymentStatus)
VALUES
(1, 12000, 'Cash', 'Paid'),

(2, 9000, 'Mobile Banking', 'Paid'),

(3, 10500, 'Card', 'Pending'),

(4, 10000, 'Bank Transfer', 'Paid'),

(5, 2000, 'Cash', 'Paid');
