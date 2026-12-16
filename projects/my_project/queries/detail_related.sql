/* detail_related.sql
   DETAIL PAGE: Show the stylist and service
   for the selected appointment.
*/

-- Display the stylist and service for this appointment
SELECT
    s.stylist_name,
    sv.service_name,
    a.appointment_date,
    a.appointment_time
FROM Appointment a
JOIN Stylist s
    ON a.stylist_id = s.stylist_id
JOIN Services sv
    ON a.service_id = sv.service_id
WHERE a.appointment_id = :id;
