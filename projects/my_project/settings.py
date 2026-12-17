# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Beauty Shop Appointment System"            # the name at the top of every page
TAGLINE = "Manage customer appointments, stylists, and beauty services"  # one sentence about your project
ICON = "asterisk"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Tisha Patterson"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/pattersontish-glitch/Beauty-Shop"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "appointment"
ITEMS = "appointments"

BROWSE_TITLE = "All Appointments"
BROWSE_INTRO = "View all beauty shop appointments. Click an appointment to see customer, stylist, and service details."

DETAIL_RELATED_TITLE = "Appointment Details"
DETAIL_RELATED_EMPTY = "No appointment details are available."

SEARCH_HINT = "Search by customer, stylist, or service"

REPORT_TITLE = "Summary"
REPORT_INTRO = "See how many appointments were booked for each service."

ADD_TITLE = "Add an Appointment"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {
        "name": "customer_id",
        "label": "Customer ID",
        "type": "number",
        "required": True
    },
    {
        "name": "stylist_id",
        "label": "Stylist ID",
        "type": "number",
        "required": True
    },
    {
        "name": "service_id",
        "label": "Service ID",
        "type": "number",
        "required": True
    },
    {
        "name": "appointment_date",
        "label": "Appointment Date",
        "type": "date",
        "required": True
    },
    {
    "name": "appointment_time",
    "label": "Appointment Time (Pacific Time)",
    "type": "select",
    "options": "queries/time_options.sql",
    "required": True
}

]
