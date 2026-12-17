/* add.sql   ADD PAGE: saves the form as a new row      (Part 4, Step 11 of the guide)
   One INSERT. Each placeholder matches the "name" of a box in ADD_FORM in
   settings.py: a box named "title" fills :title. An empty box arrives as
   NULL. Leave the primary key out, so SQLite numbers the new row itself.
   Placeholders: one for each box in ADD_FORM, written :name

   The library version: projects/library_example/queries/add.sql
   Write your SQL below this comment. */
-- Insert a new appointment


-- Add a new appointment using Pacific Time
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
    printf('%02d:%02d',
        CAST(:appointment_time AS INTEGER) / 100,
        CAST(:appointment_time AS INTEGER) % 100
    )
);
