-- REQUIREMENT 6: ACTUAL RETURN DATES
-- =====================================================

SELECT
    RentalID,
    ActualReturnDate
FROM Rental;


-- =====================================================
-- REQUIREMENT 7: DISPLAY PAYMENT INFORMATION
-- =====================================================

SELECT
    P.PaymentID,
    P.RentalID,
    P.PaymentDate,
    P.Amount,
    P.PaymentMethod,
    P.PaymentStatus
FROM Payment P;


-- =====================================================
-- REQUIREMENT 8: DISPLAY RENTAL STATUS
-- =====================================================

SELECT
    RentalID,
    RentalStatus
FROM Rental;


-- =====================================================
-- REQUIREMENT 9: CUSTOMER RENTAL HISTORY
-- Change CustomerID to view another customer
-- =====================================================

SELECT
    C.CustomerID,
    C.CustomerName,
    V.Brand,
    V.Model,
    V.RegistrationNumber,
    R.RentalStartDate,
    R.ExpectedReturnDate,
    R.ActualReturnDate,
    R.RentalStatus
FROM Rental R
INNER JOIN Customer C
    ON R.CustomerID = C.CustomerID
INNER JOIN Vehicle V
    ON R.VehicleID = V.VehicleID
WHERE C.CustomerID = 1
ORDER BY R.RentalStartDate DESC;


-- =====================================================
-- REQUIREMENT 10: CURRENTLY AVAILABLE VEHICLES
-- =====================================================

SELECT
    V.VehicleID,
    V.RegistrationNumber,
    V.Brand,
    V.Model,
    V.RentalPrice,
    C.CategoryName
FROM Vehicle V
INNER JOIN VehicleCategory C
    ON V.CategoryID = C.CategoryID
WHERE V.VehicleStatus = 'Available'

AND NOT EXISTS (
    SELECT 1
    FROM Rental R
    WHERE R.VehicleID = V.VehicleID

      AND R.RentalStatus IN (
          'Booked',
          'Ongoing'
      )

      AND R.RentalStartDate <= CURRENT_DATE

      AND R.ExpectedReturnDate >= CURRENT_DATE
);


-- =====================================================
-- REQUIREMENT 11: TOTAL RENTAL REVENUE
-- =====================================================

SELECT
    IFNULL(SUM(Amount), 0) AS TotalRentalRevenue
FROM Payment
WHERE PaymentStatus = 'Paid';


-- =====================================================
-- REQUIREMENT 12: MOST FREQUENTLY RENTED VEHICLES
-- =====================================================

SELECT
    V.VehicleID,
    V.RegistrationNumber,
    V.Brand,
    V.Model,
    COUNT(R.RentalID) AS RentalCount
FROM Vehicle V
INNER JOIN Rental R
    ON V.VehicleID = R.VehicleID
WHERE R.RentalStatus IN (
    'Ongoing',
    'Returned'
)
GROUP BY
    V.VehicleID,
    V.RegistrationNumber,
    V.Brand,
    V.Model
ORDER BY RentalCount DESC;
