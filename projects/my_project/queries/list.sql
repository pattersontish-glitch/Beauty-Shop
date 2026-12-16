/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */
-- Show all appointments with customer, stylist, and service information
/* list.sql
   BROWSE PAGE: Display all appointments.
   Includes customer, stylist, and service information.
*/

-- Show all appointments
SELECT
    a.appointment_id AS id,
    a.appointment_date,
    c.customer_firstname,
    c.customer_lastname,
    s.stylist_name,
    sv.service_name
FROM Appointment a
JOIN Customer c
    ON a.customer_id = c.customer_id
JOIN Stylist s
    ON a.stylist_id = s.stylist_id
JOIN Services sv
    ON a.service_id = sv.service_id
ORDER BY a.appointment_date;  
