/*==========================================================================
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
*/
   


-- Customer Table
CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    customer_firstname TEXT NOT NULL,
    customer_lastname TEXT NOT NULL,
    customer_phone TEXT
);

-- Stylist Table
CREATE TABLE Stylist (
    stylist_id INTEGER PRIMARY KEY,
    stylist_name TEXT NOT NULL,
    stylist_phone TEXT,
    stylist_years INTEGER
);

-- Services Table
CREATE TABLE Services (
    service_id INTEGER PRIMARY KEY,
    service_name TEXT NOT NULL,
    service_price REAL,
    service_duration INTEGER
);

-- Appointment Table
CREATE TABLE Appointment (
    appointment_id INTEGER PRIMARY KEY,
    appointment_date TEXT NOT NULL,
    appointment_time TEXT NOT NULL,
    customer_id INTEGER NOT NULL,
    stylist_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (stylist_id) REFERENCES Stylist(stylist_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- View: Display Appointment Details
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

-- Trigger: Prevent Negative Service Prices
CREATE TRIGGER check_service_price
BEFORE INSERT ON Services
FOR EACH ROW
WHEN NEW.service_price < 0
BEGIN
    SELECT RAISE(ABORT, 'Price cannot be negative');
END;
