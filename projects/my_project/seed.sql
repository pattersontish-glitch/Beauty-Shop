/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- Insert sample data into the Customer table
INSERT INTO Customer (customer_id, customer_firstname, customer_lastname, customer_phone) VALUES
(1,'Sarah','Johnson','2095551001'),
(2,'Emily','Davis','2095551002'),
(3,'Maria','Lopez','2095551003'),
(4,'Ashley','Brown','2095551004'),
(5,'Jessica','Smith','2095551005'),
(6,'Linda','Wilson','2095551006'),
(7,'Karen','Lee','2095551007'),
(8,'Nicole','Hall','2095551008'),
(9,'Angela','Moore','2095551009'),
(10,'Michelle','Garcia','2095551010');
-- Insert sample data into the Stylist table
INSERT INTO Stylist (stylist_id, stylist_name, stylist_phone, stylist_years) VALUES
(1,'Jessica White','2095552001',5),
(2,'Amy Green','2095552002',3),
(3,'Maria Rivera','2095552003',8),
(4,'Linda Cruz','2095552004',6),
(5,'Sofia Flores','2095552005',4),
(6,'Emma Scott','2095552006',7),
(7,'Jenny Hall','2095552007',2),
(8,'Olivia King','2095552008',10),
(9,'Grace Young','2095552009',9),
(10,'Rachel Clark','2095552010',5);
--- Insert sample data into the Services table
INSERT INTO Services (service_id, service_name, service_price, service_duration) VALUES
(1,'Haircut',25.00,30),
(2,'Hair Color',65.00,90),
(3,'Highlights',85.00,120),
(4,'Facial',50.00,60),
(5,'Pedicure',35.00,45),
(6,'Manicure',25.00,30),
(7,'Waxing',20.00,20),
(8,'Blow Dry',30.00,30),
(9,'Hair Treatment',45.00,60),
(10,'Makeup',55.00,60);

-- Insert sample appointments
INSERT INTO Appointment
(appointment_id, appointment_date, appointment_time, customer_id, stylist_id, service_id)
VALUES
(1,'2027-01-05','09:00',1,1,1),
(2,'2027-01-05','10:00',2,2,2),
(3,'2027-01-06','11:00',3,3,3),
(4,'2027-01-06','12:00',4,4,4),
(5,'2027-01-07','09:30',5,5,5),
(6,'2027-01-07','10:30',6,6,6),
(7,'2027-01-08','11:30',7,7,7),
(8,'2027-01-08','13:00',8,8,8),
(9,'2027-01-09','14:00',9,9,9),
(10,'2027-01-09','15:00',10,10,10);
