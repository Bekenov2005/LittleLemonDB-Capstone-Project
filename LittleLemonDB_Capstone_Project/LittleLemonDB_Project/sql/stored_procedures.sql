-- ============================================================================
-- Little Lemon Stored Procedures
-- Procedures: GetMaxQuantity, ManageBooking, AddBooking, UpdateBooking, CancelBooking
-- ============================================================================

USE LittleLemonDB;

DROP PROCEDURE IF EXISTS GetMaxQuantity;
DROP PROCEDURE IF EXISTS ManageBooking;
DROP PROCEDURE IF EXISTS AddBooking;
DROP PROCEDURE IF EXISTS UpdateBooking;
DROP PROCEDURE IF EXISTS CancelBooking;

DELIMITER //

-- 1. GetMaxQuantity(): Displays the maximum ordered quantity in the Orders table
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS `Max Quantity in Order`
    FROM Orders;
END //

-- 2. ManageBooking(): Checks whether a table is already booked on a given date
CREATE PROCEDURE ManageBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE booking_count INT DEFAULT 0;

    SELECT COUNT(*)
    INTO booking_count
    FROM Bookings
    WHERE BookingDate = booking_date
      AND TableNumber = table_number;

    IF booking_count > 0 THEN
        SELECT CONCAT('Table ', table_number, ' is already booked') AS `Booking status`;
    ELSE
        SELECT CONCAT('Table ', table_number, ' is available') AS `Booking status`;
    END IF;
END //

-- 3. AddBooking(): Adds a new table booking record
CREATE PROCEDURE AddBooking(
    IN new_booking_id INT,
    IN customer_id INT,
    IN booking_date DATE,
    IN table_number INT
)
BEGIN
    INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
    VALUES (new_booking_id, customer_id, booking_date, table_number);

    SELECT 'New booking added' AS Confirmation;
END //

-- 4. UpdateBooking(): Updates the date of an existing booking
CREATE PROCEDURE UpdateBooking(
    IN booking_id INT,
    IN booking_date DATE
)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END //

-- 5. CancelBooking(): Deletes/cancels an existing booking by BookingID
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
END //

DELIMITER ;

-- ============================================================================
-- Test Calls for Verification
-- ============================================================================
CALL GetMaxQuantity();
CALL ManageBooking('2022-10-10', 5);
CALL ManageBooking('2022-11-12', 6);
CALL AddBooking(9, 3, '2022-12-30', 4);
CALL UpdateBooking(9, '2022-12-17');
CALL CancelBooking(9);
