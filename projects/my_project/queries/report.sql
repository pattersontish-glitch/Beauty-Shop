/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */


-- Show the total number of appointments for each service

SELECT
    s.stylist_name,
    COUNT(a.appointment_id) AS Total_Appointments
FROM Stylist s
LEFT JOIN Appointment a
    ON s.stylist_id = a.stylist_id
GROUP BY s.stylist_id, s.stylist_name
ORDER BY Total_Appointments DESC;