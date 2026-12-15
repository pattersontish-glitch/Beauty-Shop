/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */
-- Show the total number of appointments for each stylist
SELECT
    s.stylist_name,
    COUNT(a.appointment_id) AS Total_Appointments
FROM Stylist s
LEFT JOIN Appointment a
ON s.stylist_id = a.stylist_id
GROUP BY s.stylist_id
ORDER BY Total_Appointments DESC;