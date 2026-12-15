/* add_options.sql   ADD PAGE: the choices in a dropdown   (Part 4, Step 11 of the guide)
   Only needed if your Add form has a dropdown (type "select"), which is
   how a visitor picks the parent row for a foreign key.
   Returns two columns: first the id that gets saved, then the text the
   visitor sees. Name this file in the "options" of that box in settings.py.
   Need two dropdowns? Copy this file under a new name for the second one.
   Placeholders: none.

   The library version: projects/library_example/queries/add_author_options.sql
   Write your SQL below this comment. */
-- Customer options
SELECT
    customer_id AS value,
    CONCAT(customer_firstname, ' ', customer_lastname) AS label
FROM Customer
ORDER BY customer_lastname;

SELECT
    stylist_id AS value,
    stylist_name AS label
FROM Stylist
ORDER BY stylist_name;

SELECT
    service_id AS value,
    service_name AS label
FROM Services
ORDER BY service_name;