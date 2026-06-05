USE AirportManagementSystem;

-- Administrative Core Operations & State Management Updates[cite: 16]
SET SQL_SAFE_UPDATES = 0;
UPDATE Payments 
SET Method = NULL, PaymentDate = NULL 
WHERE PaymentStatus = FALSE;
SET SQL_SAFE_UPDATES = 1;

-- Relational Linking for Data Integrity[cite: 16]
UPDATE Tickets SET PaymentID = 1 WHERE TicketID = 1;
UPDATE Tickets SET PaymentID = 2 WHERE TicketID = 2;
UPDATE Tickets SET PaymentID = 3 WHERE TicketID = 3;
UPDATE Tickets SET PaymentID = 4 WHERE TicketID = 4;
UPDATE Tickets SET PaymentID = 5 WHERE TicketID = 5;
UPDATE Tickets SET PaymentID = 6 WHERE TicketID = 6;
UPDATE Tickets SET PaymentID = 7 WHERE TicketID = 7;
UPDATE Tickets SET PaymentID = 8 WHERE TicketID = 8;
UPDATE Tickets SET PaymentID = 9 WHERE TicketID = 9;
UPDATE Tickets SET PaymentID = 10 WHERE TicketID = 10;

-- Relational View Models for Query Optimization[cite: 16]
CREATE VIEW TicketDetails AS
SELECT 
    T.TicketID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    A.AirlineName,
    T.SeatNumber,
    T.BookingDate,
    T.Price,
    T.ClassType,
    DA.AirportName AS DepartureAirport,
    AA.AirportName AS ArrivalAirport,
    PM.Method AS PaymentMethod,
    PM.PaymentStatus
FROM Tickets T
JOIN Passengers P ON T.PassengerID = P.PassengerID
JOIN Flights F ON T.FlightID = F.FlightID
JOIN Airlines A ON F.AirlineID = A.AirlineID
JOIN Routes R ON F.RouteID = R.RouteID
JOIN Airports DA ON R.DepartID = DA.AirportID
JOIN Airports AA ON R.ArrivalID = AA.AirportID
LEFT JOIN Payments PM ON T.PaymentID = PM.PaymentID;

CREATE VIEW PassengerFlightInfo AS
SELECT 
    P.PassengerID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    F.FlightID,
    DA.AirportName AS DepartureAirport,
    AA.AirportName AS ArrivalAirport,
    F.DepartureDate,
    F.ArrivalDate,
    F.DepartureTime,
    F.ArrivalTime
FROM Tickets T
JOIN Passengers P ON T.PassengerID = P.PassengerID
JOIN Flights F ON T.FlightID = F.FlightID
JOIN Routes R ON F.RouteID = R.RouteID
JOIN Airports DA ON R.DepartID = DA.AirportID
JOIN Airports AA ON R.ArrivalID = AA.AirportID;

-- Conditional Value Corrections for Exception Handling[cite: 16]
UPDATE Flights
SET EstimatedArrivalTime = NULL
WHERE FlightStatus IN (
    SELECT StatusID FROM FlightStatus WHERE Description IN ('Cancelled', 'Diverted', 'Delayed')
);

CREATE VIEW FlightStatusOverview AS
SELECT 
    F.FlightID,
    A.AirlineName,
    FS.Description AS FlightStatus,
    F.DepartureDate,
    F.EstimatedArrivalTime
FROM Flights F
JOIN Airlines A ON F.AirlineID = A.AirlineID
JOIN FlightStatus FS ON F.FlightStatus = FS.StatusID;

CREATE VIEW PendingPayments AS
SELECT 
    T.TicketID,
    CONCAT(P.FirstName, ' ', P.LastName) AS PassengerName,
    T.Price,
    T.BookingDate,
    T.ClassType
FROM Tickets T
JOIN Passengers P ON T.PassengerID = P.PassengerID
LEFT JOIN Payments PM ON T.PaymentID = PM.PaymentID
WHERE PM.PaymentStatus = FALSE OR PM.PaymentStatus IS NULL;

CREATE VIEW StaffSchedule AS
SELECT 
    S.StaffID,
    CONCAT(S.FirstName, ' ', S.LastName) AS StaffName,
    S.Role,
    T.TerminalName,
    S.ShiftStart,
    S.ShiftEnd
FROM Staff S
JOIN Terminals T ON S.AssignedTerminalID = T.TerminalID;

CREATE VIEW RouteInfo AS
SELECT 
    R.RouteID,
    DA.AirportName AS DepartureAirport,
    AA.AirportName AS ArrivalAirport,
    R.Distance
FROM Routes R
JOIN Airports DA ON R.DepartID = DA.AirportID
JOIN Airports AA ON R.ArrivalID = AA.AirportID;

-- High-Performance Query Executions[cite: 16]
SELECT T.TicketID, P.FirstName, P.LastName, A.AirlineName, T.SeatNumber
FROM Tickets T
JOIN Passengers P ON T.PassengerID = P.PassengerID
JOIN Flights F ON T.FlightID = F.FlightID
JOIN Airlines A ON F.AirlineID = A.AirlineID;

SELECT A.AirlineName, COUNT(*) AS TotalFlights
FROM Flights F
JOIN Airlines A ON F.AirlineID = A.AirlineID
GROUP BY A.AirlineName;

SELECT FirstName, LastName
FROM Passengers
WHERE PassengerID IN (
    SELECT PassengerID
    FROM Tickets
    WHERE Price > 30000
);

SELECT AircraftID, Manufacturer FROM Airlines AS AL INNER JOIN Aircrafts AS AC ON AC.AirlineID = AC.AirlineID;

SELECT PA.FirstName, P.Amount, T.TicketID 
FROM Passengers AS PA 
JOIN Tickets AS T ON PA.PassengerID = T.PassengerID 
JOIN Payments AS P ON T.PaymentID = P.PaymentID;