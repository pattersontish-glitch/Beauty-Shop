/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */
-- Show all appointments where the customer last name contains the search term

-- Search appointments by customer, stylist, or service.

SELECT
    a.appointment_id AS id,
    c.customer_firstname,
    c.customer_lastname,
    s.stylist_name,
    sv.service_name,
    a.appointment_date
FROM Appointment a
JOIN Customer c
    ON a.customer_id = c.customer_id
JOIN Stylist s
    ON a.stylist_id = s.stylist_id
JOIN Services sv
    ON a.service_id = sv.service_id
WHERE c.customer_firstname LIKE '%' || :term || '%'
   OR c.customer_lastname LIKE '%' || :term || '%'
   OR s.stylist_name LIKE '%' || :term || '%'
   OR sv.service_name LIKE '%' || :term || '%'
ORDER BY a.appointment_date;