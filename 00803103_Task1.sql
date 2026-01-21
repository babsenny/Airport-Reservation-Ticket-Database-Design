-- Creating the Database
CREATE DATABASE TicketingSystem

--Using the Database
USE TicketingSystem;

--CREATE Employee Table

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(100) NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Role VARCHAR(20) CHECK (Role IN ('Ticketing Staff', 'Ticketing Supervisor')),
    CONSTRAINT CK_Employee_Email_Format CHECK (
        Email LIKE '_%@_%._%' AND
        CHARINDEX(' ', Email) = 0
    )
);

-- CREATE PASSENGER TABLE

CREATE TABLE Passenger (
    PassengerID INT PRIMARY KEY,
    PNR VARCHAR(10) UNIQUE NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    DoB DATE NOT NULL,
    MealPreference VARCHAR(20) CHECK (MealPreference IN ('Vegetarian', 'Non-Vegetarian')),
    EmergencyContact VARCHAR(15) NULL,
    CONSTRAINT CK_Passenger_Email_Format CHECK (
        Email LIKE '_%@_%._%' AND
        CHARINDEX(' ', Email) = 0
    )
);

--CREATE FLIGHT TABLE
CREATE TABLE Flight (
    FlightID INT PRIMARY KEY,
    FlightNumber VARCHAR(10) NOT NULL,
    DepartureTime DATETIME NOT NULL,
    ArrivalTime DATETIME NOT NULL,
    Origin VARCHAR(50) NOT NULL,
    Destination VARCHAR(50) NOT NULL
);

--CREATE RESERVATION TABLE
   CREATE TABLE Reservation (
    ReservationID INT PRIMARY KEY,
    PNR VARCHAR(10) UNIQUE NOT NULL,
    FlightID INT NOT NULL,
    Status VARCHAR(20) CHECK (Status IN ('Confirmed', 'Pending', 'Cancelled')),
    PreferredSeat VARCHAR(10),
    ReservationDate DATETIME NOT NULL,
    FOREIGN KEY (PNR) REFERENCES Passenger(PNR),
	FOREIGN KEY (FlightID) REFERENCES Flight(FlightID)
);

-- 5. TICKET TABLE
CREATE TABLE Ticket (
    TicketID INT PRIMARY KEY,
    ReservationID INT UNIQUE, -- 1:1 relationship with Reservation
    IssueDate DATE NOT NULL,
    IssueTime TIME NOT NULL,
    Fare DECIMAL(10,2) NOT NULL,
    SeatNumber VARCHAR(5),
    Class VARCHAR(20) CHECK (Class IN ('Business', 'FirstClass', 'Economy')),
    EmployeeID INT NOT NULL,
    BoardingNumber VARCHAR(20) NOT NULL,
    FOREIGN KEY (ReservationID) REFERENCES Reservation(ReservationID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- 6. SERVICE PRICING TABLE
CREATE TABLE ServicePricing (
    ServiceType VARCHAR(30) PRIMARY KEY, -- e.g., 'ExtraBaggage', 'MealUpgrade', 'PreferredSeat'
    PriceGBP DECIMAL(10,2) NOT NULL
);

--7. ADDITIONAL SERVICES TABLE
CREATE TABLE AdditionalServices (
    ServiceID INT PRIMARY KEY,
    TicketID INT NOT NULL,
	ExtraBaggageKG INT DEFAULT 0,
	MealUpgradeQty INT DEFAULT 0,
	PreferredSeatQty INT DEFAULT 0,
	FOREIGN KEY (TicketID) REFERENCES Ticket(TicketID)
);

--8. BAGGAGE TABLE
CREATE TABLE Baggage (
     BaggageID INT PRIMARY KEY,
	 TicketID INT NOT NULL,
	 FlightID INT NOT NULL,
	 Weight DECIMAL (10,2) NOT NULL,
	 Status VARCHAR(20) CHECK (Status IN ('CheckedIn', 'Loaded')),
	 FOREIGN KEY (TicketID) REFERENCES Ticket(TicketID)
);

-- Insertion into employee table
INSERT INTO Employee (EmployeeID, Username, Password, FullName, Email, Role) VALUES
(101, 'jdoe', 'XyZ192doe', 'John Doe', 'john.doe@airline.com', 'Ticketing Staff'),
(102, 'asmith', 'Ali3c@Sm!', 'Alice Smith', 'alice.smith@airline.com', 'Ticketing Staff'),
(103, 'bj.johnson', 'BobSecure#22', 'Bob Johnson', 'bob.johnson@airline.com', 'Ticketing Supervisor'),
(104, 'k.white', 'WhitePass99!', 'Karen White', 'karen.white@airline.com', 'Ticketing Staff'),
(105, 'mike.w', 'Mike$123!', 'Mike Wilson', 'mike.wilson@airline.com', 'Ticketing Staff'),
(106, 'linda.m', 'L1ndaM!2024', 'Linda Moore', 'linda.moore@airline.com', 'Ticketing Supervisor'),
(107, 'tomc', 'TCarter#8!', 'Tom Carter', 'tom.carter@airline.com', 'Ticketing Staff'),
(108, 'j.green', 'JGreen@12!!', 'Jessica Green', 'jessica.green@airline.com', 'Ticketing Staff'),
(109, 'chris.cox', 'Cox@Secure22', 'Chris Cox', 'chris.cox@airline.com', 'Ticketing Supervisor'),
(110, 'rach.t', 'RachelT99!', 'Rachel Thomas', 'rachel.thomas@airline.com', 'Ticketing Staff'),
(111, 'paul.s', 'Pscott@456!', 'Paul Scott', 'paul.scott@airline.com', 'Ticketing Staff');

-- Insertion into the Passenger table
INSERT INTO Passenger (PassengerID, PNR, FirstName, LastName, Email, DoB, MealPreference, EmergencyContact) VALUES
(2001, 'XPNR001', 'Emma', 'Brown', 'emma.brown@gmail.com', '1980-05-20', 'Vegetarian', '07123456780'),
(2002, 'XPNR002', 'Liam', 'Smith', 'liam.smith@gmail.com', '2000-11-12', 'Non-Vegetarian', '07123456781'),
(2003, 'XPNR003', 'Olivia', 'Johnson', 'olivia.j@gmail.com', '1975-03-30', 'Vegetarian', NULL),
(2004, 'XPNR004', 'Noah', 'Williams', 'noah.w@gmail.com', '1995-06-15', 'Non-Vegetarian', '07123456783'),
(2005, 'XPNR005', 'Ava', 'Jones', 'ava.j@gmail.com', '1990-08-22', 'Vegetarian', '07123456784'),
(2006, 'XPNR006', 'Sophia', 'Garcia', 'sophia.g@gmail.com', '1969-12-01', 'Non-Vegetarian', NULL),
(2007, 'XPNR007', 'Isabella', 'Miller', 'isabella.m@gmail.com', '2003-07-11', 'Vegetarian', '07123456786'),
(2008, 'XPNR008', 'Mason', 'Davis', 'mason.d@gmail.com', '1985-01-25', 'Non-Vegetarian', NULL),
(2009, 'XPNR009', 'Ethan', 'Martinez', 'ethan.m@gmail.com', '2001-04-10', 'Vegetarian', NULL),
(2010, 'XPNR010', 'Mia', 'Hernandez', 'mia.h@gmail.com', '1970-10-05', 'Non-Vegetarian', '07123456789');

-- Insertion into the flight table
INSERT INTO Flight (FlightID, FlightNumber, DepartureTime, ArrivalTime, Origin, Destination) VALUES
(501, 'BA247', '2025-04-20 08:15:00', '2025-04-20 10:40:00', 'London', 'Paris'),
(502, 'LH303', '2025-04-21 09:00:00', '2025-04-21 11:30:00', 'London', 'Berlin'),
(503, 'AF789', '2025-04-22 13:45:00', '2025-04-22 16:20:00', 'Paris', 'Madrid'),
(504, 'AZ901', '2025-04-23 12:00:00', '2025-04-23 14:45:00', 'Berlin', 'Rome'),
(505, 'IB234', '2025-04-24 17:30:00', '2025-04-24 20:10:00', 'Madrid', 'London'),
(506, 'BA999', '2025-04-25 07:00:00', '2025-04-25 09:20:00', 'London', 'Amsterdam'),
(507, 'KLM401', '2025-04-26 10:00:00', '2025-04-26 12:25:00', 'Amsterdam', 'Vienna'),
(508, 'LX321', '2025-04-27 16:00:00', '2025-04-27 19:30:00', 'Vienna', 'Zurich'),
(509, 'FR220', '2025-04-28 06:45:00', '2025-04-28 09:15:00', 'Zurich', 'Rome'),
(510, 'BA500', '2025-04-29 14:30:00', '2025-04-29 17:00:00', 'Rome', 'London');

-- Insertion into the Reservation Table
INSERT INTO Reservation (ReservationID, PNR, FlightID, Status, PreferredSeat, ReservationDate) VALUES
(3001, 'XPNR001', 501, 'Confirmed', '12A', '2025-04-13'),
(3002, 'XPNR002', 501, 'Pending', '15B', '2025-04-13'),
(3003, 'XPNR003', 502, 'Confirmed', '10C', '2025-04-14'),
(3004, 'XPNR004', 503, 'Cancelled', '9A', '2025-04-14'),
(3005, 'XPNR005', 504, 'Confirmed', '8B', '2025-04-15'),
(3006, 'XPNR006', 505, 'Pending', NULL, '2025-04-16'),
(3007, 'XPNR007', 506, 'Confirmed', '14D', '2025-04-17'),
(3008, 'XPNR008', 507, 'Confirmed', '16E', '2025-04-17'),
(3009, 'XPNR009', 508, 'Confirmed', NULL, '2025-04-18'),
(3010, 'XPNR010', 509, 'Confirmed', '2A', '2025-04-18')

-- Insertion into the Ticket Table
INSERT INTO Ticket (TicketID, ReservationID, IssueDate, IssueTime, Fare, SeatNumber, Class, EmployeeID, BoardingNumber) VALUES
(4001, 3001, '2025-04-13', '09:00:00', 140.50, '12A', 'Business', 101, 'BRD001'),
(4002, 3003, '2025-04-14', '10:00:00', 150.00, '10C', 'Business', 102, 'BRD002'),
(4003, 3005, '2025-04-15', '14:00:00', 210.75, '8B', 'Business', 103, 'BRD003'),
(4004, 3007, '2025-04-17', '11:30:00', 99.99, '14D', 'Economy', 104, 'BRD004'),
(4005, 3008, '2025-04-17', '11:45:00', 135.25, '16E', 'Business', 105, 'BRD005'),
(4006, 3010, '2025-04-18', '07:20:00', 175.60, '2A', 'FirstClass', 106, 'BRD006'),
(4007, 3009, '2025-04-18', '13:30:00', 160.00, '18A', 'Economy', 107, 'BRD007');

--Insert into the AdditionalServices Table
INSERT INTO AdditionalServices (ServiceID, TicketID, ExtraBaggageKG, MealUpgradeQty, PreferredSeatQty) VALUES
(5001, 4001, 10, 1, 0),
(5002, 4002, 0, 1, 1),
(5003, 4003, 15, 0, 1),
(5004, 4004, 0, 0, 1),
(5005, 4005, 5, 1, 0),
(5006, 4006, 20, 1, 1),
(5007, 4007, 12, 0, 1);

--
INSERT INTO Baggage(BaggageID, TicketID, FlightID, Weight, Status) VALUES
 (6001, 4001, 501, 22.5, 'CheckedIn'),
 (6002, 4002, 502, 18.0, 'Loaded'),
 (6003, 4003, 504, 25.3, 'CheckedIn'),
 (6004, 4004, 506, 19.0, 'CheckedIn'),
 (6005, 4005, 507, 23.7, 'Loaded'),
 (6006, 4006, 509, 30.0, 'CheckedIn'),
 (6007, 4007, 509, 12.0, 'CheckedIn')

-- Insert into ServicePricing Table
INSERT INTO ServicePricing (ServiceType, PriceGBP) VALUES
 ('ExtraBaggage', 100.00),
 ('MealUpgrade',  20.00),
 ('PreferredSeat',  30.00)


 --QUESTION 2
 -- CONSTRAINT TO CHECK THAT THE RESERVATION DATE IS NOT IN THE PAST
 ALTER TABLE RESERVATION 
 ADD CONSTRAINT CK_ReservationDate
 CHECK (ReservationDate >= CAST(GETDATE() AS DATE))

 -- QUESTION 3
 -- Passengers with a pending reservation and passengers with age more than 40 years
 -SELECT 
    p.PassengerID,
    p.FirstName,
    p.LastName,
    p.Email,
    p.DoB,
    DATEDIFF(YEAR, p.DoB, GETDATE()) - 
        CASE 
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, p.DoB, GETDATE()), p.DoB) > GETDATE() THEN 1 
            ELSE 0 
        END AS Age,
    r.ReservationID,
    r.Status
FROM 
    Passenger p
JOIN 
    Reservation r ON p.PNR = r.PNR
WHERE 
    r.Status = 'Pending'
    AND (
        DATEDIFF(YEAR, p.DoB, GETDATE()) - 
        CASE 
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, p.DoB, GETDATE()), p.DoB) > GETDATE() THEN 1 
            ELSE 0 
        END
    ) > 40;

-- QUESTION 4A
-- A stored procedure that seraches for passengers by their last name
CREATE PROCEDURE SearchPassengerByLastName
    @SearchTerm VARCHAR(50)
AS
BEGIN
    SELECT 
        p.PassengerID,
        p.FirstName,
        p.LastName,
        p.Email,
        t.TicketID,
        t.IssueDate,
        t.IssueTime,
        t.SeatNumber,
        t.Class,
        t.Fare,
        t.BoardingNumber
    FROM 
        Passenger p
    JOIN 
        Reservation r ON p.PNR = r.PNR
    JOIN 
        Ticket t ON r.ReservationID = t.ReservationID
    WHERE 
        p.LastName LIKE '%' + @SearchTerm + '%'
    ORDER BY 
        t.IssueDate DESC, t.IssueTime DESC;
END;

-- Executing the stored procedure
EXEC SearchPassengerByLastName 'on';


-- QUESTION 4B
-- Function to return the list of passengers in business class with a reservation of today and their meal requirements

CREATE FUNCTION GetTodayBusinessClassPassengers()
RETURNS TABLE
AS
RETURN
(
    SELECT 
        p.PassengerID,
        p.FirstName,
        p.LastName,
        p.MealPreference,
        t.Class,
        r.ReservationDate
    FROM 
        Passenger p
    JOIN 
        Reservation r ON p.PNR = r.PNR
    JOIN 
        Ticket t ON r.ReservationID = t.ReservationID
    WHERE 
        CONVERT(DATE, r.ReservationDate) = CONVERT(DATE, GETDATE()) 
        AND t.Class = 'Business'
);

SELECT * FROM GetTodayBusinessClassPassengers();


-- QUESTION 4C  a stored procedure that inserts a new employee into the database
CREATE PROCEDURE InsertEmployee
    @EmployeeID INT,
    @Username VARCHAR(50),
    @Password VARCHAR(100),
    @FullName VARCHAR(100),
    @Email VARCHAR(100),
    @Role VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        INSERT INTO Employee (EmployeeID, Username, Password, FullName, Email, Role)
        VALUES (@EmployeeID, @Username, @Password, @FullName, @Email, @Role);

        PRINT 'Employee inserted successfully.';
    END TRY
    BEGIN CATCH
        PRINT 'Error inserting employee: ' + ERROR_MESSAGE();
    END CATCH
END;

--- Testing the stored procedure

EXEC InsertEmployee
    @EmployeeID = 112, 
    @Username = 'ennybabs1207', 
    @Password = 'password123', 
    @FullName = 'Eniola Babafemi', 
    @Email = 'ennybabs@example.com', 
    @Role = 'Ticketing Staff';


-- QUESTION 4D a stored that updates the details of a passenger that has booked a flight before
CREATE PROCEDURE UpdatePassengerDetails
    @PassengerID INT,
    @PNR VARCHAR(10),
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Email VARCHAR(100),
    @DoB DATE,
    @MealPreference VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Check if the PassengerID exists or if the PNR exists
        IF EXISTS (SELECT 1 FROM Passenger WHERE PassengerID = @PassengerID OR PNR = @PNR)
        BEGIN
            -- Update the passenger details based on PassengerID or PNR
            UPDATE Passenger
            SET
                FirstName = @FirstName,
                LastName = @LastName,
                Email = @Email,
                DoB = @DoB,
                MealPreference = @MealPreference
            WHERE PassengerID = @PassengerID OR PNR = @PNR;

            PRINT 'Passenger details updated successfully.';
        END
        ELSE
        BEGIN
            PRINT 'Passenger with the given ID or PNR does not exist.';
        END
    END TRY
    BEGIN CATCH
        PRINT 'Error updating passenger details: ' + ERROR_MESSAGE();
    END CATCH
END;

-- testing the stored procedure
-- updating the details of the Passenger with and ID of 2001. Changing the meal preference, email, first name and last name. 

EXEC UpdatePassengerDetails
    @PassengerID = 2001,
    @PNR = 'XPNR001',
    @FirstName = 'Emily',
    @LastName = 'Browne',
    @Email = 'emily.browne@gmail.com',
    @DoB = '1980-05-20',
    @MealPreference = 'Non-Vegetarian';


--QUESTION 5
CREATE VIEW EmployeeFlightRevenue AS
SELECT
    e.EmployeeID,
    e.FullName,
    f.FlightID,
    f.FlightNumber,
    t.TicketID,
    t.BoardingNumber,
    t.Fare,
    ISNULL(sp_baggage.PriceGBP, 0) * ISNULL(asrv.ExtraBaggageKG, 0) AS ExtraBaggageFee,
    ISNULL(sp_meal.PriceGBP, 0) * ISNULL(asrv.MealUpgradeQty, 0) AS MealUpgradeFee,
    ISNULL(sp_seat.PriceGBP, 0) * ISNULL(asrv.PreferredSeatQty, 0) AS PreferredSeatFee,
    t.Fare +
        ISNULL(sp_baggage.PriceGBP, 0) * ISNULL(asrv.ExtraBaggageKG, 0) +
        ISNULL(sp_meal.PriceGBP, 0) * ISNULL(asrv.MealUpgradeQty, 0) +
        ISNULL(sp_seat.PriceGBP, 0) * ISNULL(asrv.PreferredSeatQty, 0) AS TotalRevenue
FROM
    Ticket t
    INNER JOIN Employee e ON t.EmployeeID = e.EmployeeID
    INNER JOIN Reservation r ON t.ReservationID = r.ReservationID
    INNER JOIN Flight f ON r.FlightID = f.FlightID
    LEFT JOIN AdditionalServices asrv ON t.TicketID = asrv.TicketID
    LEFT JOIN ServicePricing sp_baggage ON sp_baggage.ServiceType = 'ExtraBaggage'
    LEFT JOIN ServicePricing sp_meal ON sp_meal.ServiceType = 'MealUpgrade'
    LEFT JOIN ServicePricing sp_seat ON sp_seat.ServiceType = 'PreferredSeat';

-- checking for the total revenue generated by employeeID 101 on flightID of 501
SELECT *
FROM EmployeeFlightRevenue
WHERE EmployeeID = 101 AND FlightID = 501;


--  QUESTION 6
ALTER TABLE Reservation
ADD SeatStatus VARCHAR(20) CHECK (SeatStatus IN ('Pending', 'Reserved')) DEFAULT 'Pending';

CREATE TRIGGER trg_UpdateSeatStatus
ON Ticket
AFTER INSERT
AS
BEGIN
    UPDATE Reservation
    SET SeatStatus = 'Reserved'
    FROM Reservation r
    INNER JOIN inserted i ON r.ReservationID = i.ReservationID;
END;
-- UPDATING THE RESERVATION TABLE
--  Setting SeatStatus to 'Reserved' where a ticket exists
UPDATE Reservation
SET SeatStatus = 'Reserved'
WHERE ReservationID IN (
    SELECT ReservationID FROM Ticket
);

-- Setting SeatStatus to 'Pending' where a ticket does NOT exist
UPDATE Reservation
SET SeatStatus = 'Pending'
WHERE ReservationID NOT IN (
    SELECT ReservationID FROM Ticket
);

-- issuing a ticket for reservation ID of 3002 to check if the seat status will be updated
-- Insert a Ticket for ReservationID 3002
INSERT INTO Ticket (TicketID, ReservationID, IssueDate, IssueTime, Fare, SeatNumber, Class, EmployeeID, BoardingNumber)
VALUES (4008, 3002, '2025-04-13', '08:00:00', 150.00, '15B', 'Economy', 111, 'B123456');

--checking to see that the  reservation seat status for reservationID 3002 has been updated
select *
from Reservation
where ReservationID = 3002

-- QUESTION 7
-- Create function to get total checked-in baggage for a specific flight and date
CREATE FUNCTION GetCheckedInBaggageCount (
    @FlightID INT,
    @DepartureDate DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @BaggageCount INT;

    SELECT @BaggageCount = COUNT(b.BaggageID)
    FROM Baggage b
    INNER JOIN Ticket t ON b.TicketID = t.TicketID
    INNER JOIN Reservation r ON t.ReservationID = r.ReservationID
    INNER JOIN Flight f ON r.FlightID = f.FlightID
    WHERE b.Status = 'CheckedIn'
      AND f.FlightID = @FlightID
      AND CAST(f.DepartureTime AS DATE) = @DepartureDate;

    RETURN @BaggageCount;
END;


-- Executing the function
-- Get total checked-in baggage for flight 509 on '2025-04-28'
SELECT dbo.GetCheckedInBaggageCount(509, '2025-04-28') AS CheckedInBaggage;

-- QUESTION 8A
--8a Creating a Passenger Itinerary Summary View
-- A stored that creates an itineracy view of the passengers based on the given PNR
CREATE PROCEDURE sp_GetPassengerDetailsByPNR
    @PNR VARCHAR(20)
AS
BEGIN
    SELECT 
        P.PassengerID,
        P.FirstName,
        P.LastName,
        P.Email,
        T.TicketID,
        T.SeatNumber,
        T.Class,
        F.FlightNumber,
        F.Origin,
        F.Destination,
        F.DepartureTime
    FROM Passenger P
    JOIN Reservation R ON P.PNR = R.PNR
    JOIN Ticket T ON R.ReservationID = T.ReservationID
    JOIN Flight F ON R.FlightID = F.FlightID
    WHERE R.PNR = @PNR;
END;

-- Executing the stored procedure checking for PNR XPNR001
EXEC sp_GetPassengerDetailsByPNR @PNR = 'XPNR001';

-- QUESTION 8B
--8B
-- Find passengers whose age is greater than the average age of all the customers
SELECT PassengerID, FirstName, LastName, DoB,
       DATEDIFF(YEAR, DoB, GETDATE()) AS Age
FROM Passenger
WHERE DATEDIFF(YEAR, DoB, GETDATE()) > (
    SELECT AVG(DATEDIFF(YEAR, DoB, GETDATE()))
    FROM Passenger
);

-- SECURITY CODES

-- Ticketing Staff Login
CREATE LOGIN eniola_staff
WITH PASSWORD = 'StaffStrong@123';

CREATE LOGIN babs_staff
WITH PASSWORD = 'Staffbabs@123';

-- Ticketing Supervisor Login
CREATE LOGIN eniola_supervisor
WITH PASSWORD = 'SupervisorStrong@123';

--Creating users for the staff and supervisor
CREATE USER eniola_staff_user FOR LOGIN eniola_staff;
CREATE USER babs_staff_user FOR LOGIN babs_staff;
CREATE USER eniola_supervisor_user FOR LOGIN eniola_supervisor;

--Creating staff and supervisor roles
CREATE ROLE TicketingStaffRole;
CREATE ROLE TicketingSupervisorRole;

--Assigning staff to TicketingStaffRole
ALTER ROLE TicketingStaffRole ADD MEMBER eniola_staff_user;
ALTER ROLE TicketingStaffRole ADD MEMBER babs_staff_user;

--Assigning staff to TicketingSupervisorRole
ALTER ROLE TicketingSupervisorRole ADD MEMBER eniola_supervisor_user ;


-- Staff can read passengers, reservations, tickets, flights,baggage,additionalservices and servicepricing table
GRANT SELECT ON Passenger TO TicketingStaffRole;
GRANT SELECT ON Reservation TO TicketingStaffRole;
GRANT SELECT ON Ticket TO TicketingStaffRole;
GRANT SELECT ON Flight TO TicketingStaffRole;
GRANT SELECT ON Baggage TO TicketingStaffRole
GRANT SELECT ON AdditionalServices TO TicketingStaffRole
GRANT SELECT ON ServicePricing TO TicketingStaffRole

-- Staff can insert reservations, tickets and passengers, additionalservices,
GRANT INSERT ON Reservation TO TicketingStaffRole;
GRANT INSERT ON Ticket TO TicketingStaffRole;
GRANT INSERT ON Passenger TO TicketingStaffRole;
GRANT INSERT ON AdditionalServices TO TicketingStaffRole


-- Full access to view, insert, update, delete for supervisors
GRANT SELECT, INSERT, UPDATE, DELETE ON Passenger TO TicketingSupervisorRole;
GRANT SELECT, INSERT, UPDATE, DELETE ON Reservation TO TicketingSupervisorRole;
GRANT SELECT, INSERT, UPDATE, DELETE ON Ticket TO TicketingSupervisorRole;
GRANT SELECT, INSERT, UPDATE, DELETE ON Flight TO TicketingSupervisorRole;
GRANT SELECT, INSERT, UPDATE, DELETE ON Baggage TO TicketingSupervisorRole
GRANT SELECT, INSERT, UPDATE, DELETE ON ServicePricing TO TicketingSupervisorRole;

-- Supervisors can view and update Employee info
GRANT SELECT, UPDATE ON Employee TO TicketingSupervisorRole;

/*  Granting permissions to both the ticketing supervisors and ticketing staff to execute the stored procedure to seach for
passengers last name */
GRANT EXECUTE ON OBJECT::SearchPassengerByLastName TO TicketingStaffRole;
GRANT EXECUTE ON OBJECT::SearchPassengerByLastName TO TicketingSupervisorRole;

/* Granting permissions to allow only the ticketing supervisor use the stored procedure
that allows for the insertion of a new employee */
GRANT EXECUTE ON OBJECT::InsertEmployee TO TicketingSupervisorRole;

/* Granting permissions to allow both the ticketing supervisor and staff to execute 
the stored procedure that updates the details of a passenger that
has booked a flight before */

GRANT EXECUTE ON OBJECT::UpdatePassengerDetails TO TicketingStaffRole;
GRANT EXECUTE ON OBJECT::UpdatePassengerDetails TO TicketingSupervisorRole;

/* Granting permissions to allow only the ticketing supervisor to execute the view that includes
details on revenue generated by each employee */
GRANT SELECT ON EmployeeFlightRevenue TO TicketingSupervisorRole

-- Deny staff from viewing revenue info 
DENY SELECT ON EmployeeFlightRevenue TO TicketingStaffRole;

--Granting permissions for staff and supervisor to view information on checked in baggage
GRANT EXECUTE ON OBJECT::GetCheckedInBaggageCount TO TicketingStaffRole;
GRANT EXECUTE ON OBJECT::GetCheckedInBaggageCount TO TicketingSupervisorRole;
GRANT SELECT ON Baggage TO TicketingStaffRole;

