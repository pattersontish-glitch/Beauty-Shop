/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */
-- create the Customer table using customer_id as the primary key, customer_firstname and customer_lastname as text, and customer_phone as text.
-- customer_lastname is required, customer_firstname is required, customer_phone is optional.


CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    customer_firstname TEXT NOT NULL,
    customer_lastname TEXT NOT NULL,
    customer_phone TEXT
);


-- create the Stylist table using stylist_id as the primary key, stylist_name as text, stylist_phone as text, and stylist_years as integer.
-- stylist_name is required, stylist_phone is optional, stylist_years is optional.

CREATE TABLE Stylist (
    stylist_id INTEGER PRIMARY KEY,
    stylist_name TEXT NOT NULL,
    stylist_phone TEXT,
    stylist_years INTEGER
);

--Create the Services table using service_id as the primary key, service_name as text, service_price as real, and service_duration as integer.
--service_name is required, service_price is optional, service_duration is optional.

CREATE TABLE Services (
    service_id INTEGER PRIMARY KEY,
    service_name TEXT NOT NULL,
    service_price REAL,
    service_duration INTEGER
);


-- create the Appointment table using appointment_id as the primary key, 
-- appointment_date as text, appointment_time as text, customer_id as a foreign key 
-- referencing Customer(customer_id), stylist_id as a foreign key referencing Stylist(stylist_id), and service_id as a foreign key referencing Services(service_id).
-- appointment_date is required, appointment_time is required, customer_id is required, stylist_id is required, service_id is required.

CREATE TABLE Appointment (
    appointment_id INTEGER PRIMARY KEY,
    appointment_date TEXT,
    appointment_time TEXT,
    customer_id INTEGER,
    stylist_id INTEGER,
    service_id INTEGER,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (stylist_id) REFERENCES Stylist(stylist_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- Create a view to join the tables and display appointment details

CREATE VIEW Appointment_Details AS
SELECT
    a.appointment_id,
    c.customer_firstname || ' ' || c.customer_lastname AS Customer,
    s.stylist_name,
    sv.service_name,
    sv.service_price,
    a.appointment_date,
    a.appointment_time
FROM Appointment a
JOIN Customer c ON a.customer_id = c.customer_id
JOIN Stylist s ON a.stylist_id = s.stylist_id
JOIN Services sv ON a.service_id = sv.service_id;

-- If the service price is negative, abort the insert and raise an error message.


-- If the service price is negative, stop the insert
-- and show an error message.

CREATE TRIGGER Check_Service_Price
BEFORE INSERT ON Services
FOR EACH ROW
WHEN NEW.service_price < 0
BEGIN
<<<<<<< HEAD
    SELECT RAISE(ABORT, 'Price cannot be negative');
END;
=======
    IF NEW.service_price < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price cannot be negative';
    END IF;
END;

>>>>>>> 24099f2d6bf260c51096f7bd63c607300d7d8f8b

