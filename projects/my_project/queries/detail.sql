/* detail.sql
   DETAIL PAGE: Show information for one appointment.
   Uses the appointment ID to display the correct details.
*/

-- Show customer, stylist, service, date, and time
-- for the selected appointment
SELECT
    a.appointment_id AS id,
    c.customer_firstname,
    c.customer_lastname,
    a.appointment_date,
    a.appointment_time,
    s.stylist_name,
    sv.service_name
FROM Appointment a
JOIN Customer c
    ON a.customer_id = c.customer_id
JOIN Stylist s
    ON a.stylist_id = s.stylist_id
JOIN Services sv
    ON a.service_id = sv.service_id
WHERE a.appointment_id = :id;
