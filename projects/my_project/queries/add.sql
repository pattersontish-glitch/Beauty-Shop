/* add.sql   ADD PAGE: saves the form as a new row      (Part 4, Step 11 of the guide)
   One INSERT. Each placeholder matches the "name" of a box in ADD_FORM in
   settings.py: a box named "title" fills :title. An empty box arrives as
   NULL. Leave the primary key out, so SQLite numbers the new row itself.
   Placeholders: one for each box in ADD_FORM, written :name

   The library version: projects/library_example/queries/add.sql
   Write your SQL below this comment. */
-- Insert a new appointment


-- Add a new beauty shop appointment
INSERT INTO Appointment (
    customer_id,
    stylist_id,
    service_id,
    appointment_date,
    appointment_time
)
VALUES (
    :customer_id,
    :stylist_id,
    :service_id,
    :appointment_date,
    :appointment_time
);
