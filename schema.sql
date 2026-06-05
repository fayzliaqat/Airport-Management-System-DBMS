-- Final Project Database Management Systems[cite: 19]
CREATE DATABASE AirportManagementSystem;
USE AirportManagementSystem;

-- Core Schema Definitions
CREATE TABLE Airports (
    AirportID INT PRIMARY KEY,
    AirportName VARCHAR(100),
    City VARCHAR(30),
    Country VARCHAR(30)
);

CREATE TABLE Airlines (
    AirlineID INT PRIMARY KEY,
    AirlineName VARCHAR(50),
    Country VARCHAR(30),
    AirlineCode VARCHAR(10),
    ContactInfo VARCHAR(100) NULL
);

CREATE TABLE Aircrafts (
    AircraftID INT PRIMARY KEY,
    ModelNumber VARCHAR(30),
    Manufacturer VARCHAR(50),
    Series VARCHAR(50) NULL,
    Capacity INT,
    YearManufactured YEAR,
    RegistrationNumber VARCHAR(30),
    AircraftType VARCHAR(30),
    AirlineID INT,
    FOREIGN KEY (AirlineID) REFERENCES Airlines(AirlineID)
);

CREATE TABLE Terminals (
    TerminalID INT PRIMARY KEY,
    TerminalName VARCHAR(20),
    GateNo VARCHAR(10) NULL
);

CREATE TABLE FlightStatus (
    StatusID INT PRIMARY KEY,
    Description VARCHAR(100)
);

CREATE TABLE Routes (
    RouteID INT PRIMARY KEY,
    Distance INT,
    DepartID INT,
    ArrivalID INT,
    FOREIGN KEY (DepartID) REFERENCES Airports(AirportID),
    FOREIGN KEY (ArrivalID) REFERENCES Airports(AirportID)
);

CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    AirlineID INT,
    AircraftID INT,
    TerminalID INT,
    RouteID INT,
    FlightStatus INT,
    DepartureDate DATE,
    DepartureTime TIME,
    ArrivalDate DATE,
    ArrivalTime TIME,
    EstimatedArrivalTime DATETIME NULL,
    FOREIGN KEY (AirlineID) REFERENCES Airlines(AirlineID),
    FOREIGN KEY (AircraftID) REFERENCES Aircrafts(AircraftID),
    FOREIGN KEY (TerminalID) REFERENCES Terminals(TerminalID),
    FOREIGN KEY (RouteID) REFERENCES Routes(RouteID),
    FOREIGN KEY (FlightStatus) REFERENCES FlightStatus(StatusID)
);

CREATE TABLE Passengers (
    PassengerID INT PRIMARY KEY,
    FirstName VARCHAR(30),
    LastName VARCHAR(30),
    PassportNo VARCHAR(30),
    Nationality VARCHAR(20),
    DateOfBirth DATE,
    PhoneNumber INT NULL,
    Email VARCHAR(100) NULL
);

CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY,
    PassengerID INT,
    FlightID INT,
    SeatNumber VARCHAR(10),
    BookingDate DATE,
    Price DECIMAL(10, 2),
    ClassType VARCHAR(30),
    FOREIGN KEY (PassengerID) REFERENCES Passengers(PassengerID),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
	TicketID INT,
    Amount DECIMAL(10, 2),
    PaymentStatus BOOL,
    Method VARCHAR(30) NULL,
    PaymentDate DATE NULL,
    FOREIGN KEY (TicketID) REFERENCES Tickets(TicketID)
);

-- Cyclic dependency resolution
ALTER TABLE Tickets 
ADD PaymentID INT, 
ADD CONSTRAINT FK_PaymentID FOREIGN KEY (PaymentID) REFERENCES Payments(PaymentID);

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY,
    FirstName VARCHAR(30),
    LastName VARCHAR(30),
    Role VARCHAR(50),
    AssignedTerminalID INT,
    Salary DECIMAL(10,2),
    PhoneNumber INT NULL,
    Email VARCHAR(100) NULL,
    ShiftStart TIME,
    ShiftEnd TIME,
    FOREIGN KEY (AssignedTerminalID) REFERENCES Terminals(TerminalID)
);

-- Data Seeding / Sample Records[cite: 16]
INSERT INTO Passengers VALUES
(1, 'Fayz', 'Liaqat', 'PK1662174', 'Pakistan', '1982-11-10', 305463024, 'fayzliaqat@gmail.com'),
(2, 'Abdulrehman', 'Mirza', 'US1341550', 'USA', '1998-08-30', 306225764, 'abdulrehman.mirza@gmail.com'),
(3, 'Muhammad', 'Sohaib', 'IT5668035', 'Italy', '1982-02-06', 305547431, 'muhammad.sohaib@gmail.com'),
(4, 'Muhammad', 'Adeel', 'PK9922966', 'Pakistan', '1998-09-08', 306818866, 'muhammadadeel@gmail.com'),
(5, 'George', 'Ben', 'UK2531303', 'UK', '1986-09-15', 306871221, 'george.ben@gmail.com'),
(6, 'Areeba', 'Noor', 'PK5678990', 'Pakistan', '1995-05-20', 300567888, 'areeba.noor@gmail.com'),
(7, 'Usman', 'Raza', 'PK7894562', 'Pakistan', '1992-03-11', 306998877, 'usman.raza@gmail.com'),
(8, 'Fatima', 'Javed', 'UK1452365', 'UK', '1999-08-25', 309112233, 'fatima.javed@ukmail.com'),
(9, 'Ali', 'Rehman', 'SA7723412', 'Saudi Arabia', '1985-07-12', 307771188, 'ali.rehman@sa.com'),
(10, 'Jessica', 'Brown', 'US1234567', 'USA', '1990-12-01', 308998877, 'jessica.brown@usmail.com');

INSERT INTO Airlines VALUES
(1, 'PIA', 'Pakistan', 'PK', 'contact@pia.com'),
(2, 'Emirates', 'UAE', 'EK', 'info@emirates.com'),
(3, 'British Airways', 'UK', 'BA', 'support@britishairways.com'),
(4, 'Qatar Airways', 'Qatar', 'QR', 'support@qatarairways.com'),
(5, 'United Airlines', 'USA', 'UA', 'support@united.com'),
(6, 'ITA Airways', 'Italy', 'IT', 'support@ita.com'),
(7, 'Air India', 'India', 'AI', 'info@airindia.com'),
(8, 'Turkish Airlines', 'Turkey', 'TK', 'support@turkish.com'),
(9, 'Singapore Airlines', 'Singapore', 'SQ', 'help@singaporeair.com'),
(10, 'Japan Airlines', 'Japan', 'JL', 'service@jal.com');

INSERT INTO Aircrafts VALUES
(1, 'A320', 'Airbus', 'Neo', 180, 2016, 'REG001', 'Passenger', 1),
(2, 'B777', 'Boeing', 'ER', 300, 2018, 'REG002', 'Passenger', 3),
(3, 'A380', 'Airbus', 'Super', 500, 2019, 'REG003', 'Passenger', 6),
(4, 'B737', 'Boeing', 'MAX', 160, 2020, 'REG004', 'Passenger', 2),
(5, 'A330', 'Airbus', 'XWB', 250, 2017, 'REG005', 'Passenger', 5),
(6, 'E190', 'Embraer', 'Standard', 100, 2015, 'REG006', 'Passenger', 4),
(7, 'CRJ900', 'Bombardier', 'NextGen', 90, 2014, 'REG007', 'Passenger', 2),
(8, 'B787', 'Boeing', 'Dreamliner', 242, 2020, 'REG008', 'Passenger', 4),
(9, 'A310', 'Airbus', 'Classic', 280, 2013, 'REG009', 'Passenger', 1),
(10, 'MD-11', 'McDonnell Douglas', 'LongRange', 293, 2012, 'REG010', 'Passenger', 5);

INSERT INTO Terminals VALUES
(1, 'Terminal A', 'G1'),
(2, 'Terminal B', 'G2'),
(3, 'Terminal C', 'G3'),
(4, 'Terminal D', 'G4'),
(5, 'Terminal E', 'G5'),
(6, 'Terminal F', 'G6'),
(7, 'Terminal G', 'G7'),
(8, 'Terminal H', 'G8'),
(9, 'Terminal I', 'G9'),
(10, 'Terminal J', 'G10');

INSERT INTO FlightStatus VALUES
(1, 'On Time'),
(2, 'Delayed'),
(3, 'Cancelled'),
(4, 'Departed'),
(5, 'Landed'),
(6, 'Scheduled'),
(7, 'Boarding'),
(8, 'Diverted'),
(9, 'In-Flight'),
(10, 'Arrived');

INSERT INTO Airports VALUES
(1, 'Allama Iqbal International', 'Lahore', 'Pakistan'),
(2, 'John F. Kennedy International', 'New York', 'USA'),
(3, 'Heathrow Airport', 'London', 'UK'),
(4, 'Dubai International Airport', 'Dubai', 'UAE'),
(5, 'Venice Marco Polo Airport', 'Venice', 'Italy'),
(6, 'King Abdulaziz International', 'Jeddah', 'Saudi Arabia'),
(7, 'Indira Gandhi International', 'New Delhi', 'India'),
(8, 'Beijing Capital International', 'Beijing', 'China'),
(9, 'Changi Airport', 'Singapore', 'Singapore'),
(10, 'Haneda Airport', 'Tokyo', 'Japan');

INSERT INTO Routes VALUES
(1, 3930, 1, 4),
(2, 1200, 2, 5),
(3, 270, 3, 2),
(4, 2070, 5, 1),
(5, 5025, 4, 3),
(6, 1300, 1, 2),
(7, 1500, 5, 3),
(8, 1800, 3, 1),
(9, 2200, 4, 2),
(10, 3000, 2, 4);

INSERT INTO Staff VALUES
(1, 'Ali', 'Khan', 'Manager', 1, 90000.00, 301234567, 'ali.khan@airport.com', '08:00', '16:00'),
(2, 'Sana', 'Malik', 'Security', 3, 60000.00, 307654321, 'sana.malik@airport.com', '16:00', '00:00'),
(3, 'Hamza', 'Ali', 'Technician', 2, 55000.00, 301122334, 'hamza.ali@airport.com', '00:00', '08:00'),
(4, 'John', 'Smith', 'Flight Dispatcher', 3, 75000.00, 123456789, 'john.smith@airport.com', '08:00', '16:00'),
(5, 'Emily', 'Wang', 'Customer Service Agent', 2, 58000.00, 912345678, 'emily.wang@airport.com', '16:00', '00:00'),
(6, 'Carlos', 'Martinez', 'Ground Crew', 1, 52000.00, 521234567, 'carlos.martinez@airport.com', '00:00', '08:00'),
(7, 'Amina', 'Khan', 'Security Officer', 3, 60000.00, 971501234, 'amina.khan@airport.com', '08:00', '16:00'),
(8, 'Yuki', 'Tanaka', 'Maintenance Engineer', 1, 70000.00, 813012345, 'yuki.tanaka@airport.com', '16:00', '00:00'),
(9, 'Hans', 'Müller', 'Cargo Supervisor', 2, 64000.00, 491512347, 'hans.muller@airport.com', '00:00', '08:00'),
(10, 'Sarah', 'Lee', 'Operations Manager', 4, 85000.00, 600123456, 'sarah.lee@airport.com', '08:00', '16:00');