-- =====================================================
-- STEP 12: CREATE INDEXES
-- =====================================================

CREATE INDEX idx_rental_customer
ON Rental(CustomerID);

CREATE INDEX idx_rental_vehicle
ON Rental(VehicleID);

CREATE INDEX idx_rental_status
ON Rental(RentalStatus);

CREATE INDEX idx_payment_rental
ON Payment(RentalID);


-- =====================================================
-- REQUIREMENT 1: DISPLAY CUSTOMER INFORMATION
-- =====================================================

SELECT *
FROM Customer;


-- =====================================================
-- REQUIREMENT 2: DISPLAY VEHICLE CATEGORIES
-- =====================================================

SELECT *
FROM VehicleCategory;


-- =====================================================
-- REQUIREMENT 3: DISPLAY VEHICLE INFORMATION
-- =====================================================

SELECT
    V.VehicleID,
    V.RegistrationNumber,
    V.Brand,
    V.Model,
    V.RentalPrice,
    C.CategoryName,
    V.VehicleStatus
FROM Vehicle V
INNER JOIN VehicleCategory C
    ON V.CategoryID = C.CategoryID;


-- =====================================================
-- REQUIREMENT 4: DISPLAY RENTAL BOOKINGS
-- =====================================================

SELECT
    R.RentalID,
    C.CustomerName,
    V.Brand,
    V.Model,
    R.BookingDate,
    R.RentalStartDate,
    R.ExpectedReturnDate,
    R.RentalStatus
FROM Rental R
INNER JOIN Customer C
    ON R.CustomerID = C.CustomerID
INNER JOIN Vehicle V
    ON R.VehicleID = V.VehicleID;


-- =====================================================
-- REQUIREMENT 5: RENTAL START AND EXPECTED RETURN DATES
-- =====================================================

SELECT
    RentalID,
    RentalStartDate,
    ExpectedReturnDate
FROM Rental;
