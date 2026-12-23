EventHive is an event and ticket booking platform database designed using PostgreSQL. It manages users, events, and ticket bookings while maintaining proper relationships and data integrity. The database allows organizers to create events and users to book tickets for available events. It also tracks booking history, ticket availability, booking status, and event revenue.

### 1. Users

- `id` – Primary key.
- `name` – User's name.
- `email` – Unique email address.
- `password` – Hashed password.
- `role` – User role (`attendee` or `organizer`).
- `created_at` – Record creation timestamp.
- `updated_at` – Last update timestamp. `(auto-updated via trigger)`

### 2. Events

- `id` – Primary key.
- `title` – Event title.
- `description` – Event description.
- `category` – Event category.
- `date` – Event date and time.
- `location` – Event location.
- `total_seats` – Total event capacity.
- `available_seats` – Remaining available seats.
- `price` – Price per ticket.
- `organizer_id` – Foreign key referencing `users(id)`.
- `created_at` – Record creation timestamp.
- `updated_at` – Last update timestamp. `(auto-updated via trigger)`

### 3. Bookings

- `id` – Primary key.
- `event_id` – Foreign key referencing `events(id)`.
- `attendee_id` – Foreign key referencing `users(id)`.
- `tickets_booked` – Number of tickets booked.
- `total_price` – Original booking total.
- `status` – Booking status (`confirmed` or `cancelled`).
- `created_at` – Record creation timestamp.
- `updated_at` – Last update timestamp. `(auto-updated via trigger)`

Users -> Events `(One-to-Many)` One organizer can create multiple events. Each event belongs to one organizer.

Users -> Bookings `(One-to-Many)` One user can make multiple bookings. Each booking belongs to one user.

Events -> Bookings `(One-to-Many)` One event can receive multiple bookings. Each booking belongs to one event.

Users and Events have a Many-to-Many relationship through the Bookings table. A user can attend multiple events, and an event can have multiple attendees.

## Submission Links

### 1. GitHub Repository

- **README.md:** [View README](https://github.com/BadhonKhan01/pgh-assignment-03/blob/main/README.md)
- **SQL Queries:** [View queries.sql](https://github.com/BadhonKhan01/pgh-assignment-03/blob/main/queries.sql)

### 2. Entity Relationship Diagram (ERD)

- **ERD Diagram:** [View ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&layers=1&nav=1&title=Untitled%20Diagram.drawio&dark=auto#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#%7B%22pageId%22%3A%223D0V7SAxnphZ-hF2oGxO%22%7D)

### 3. Viva Videos

All four viva answers are available through the following video links.

- **Question 1 (Primary keys):** [Watch Viva Answer 1](https://drive.google.com/file/d/1e9oF1XAKbt9alxjMFN6iyOK8_bmfQPO2/view?usp=sharing)
- **Question 2 (Foreign keys):** [Watch Viva Answer 2](https://drive.google.com/file/d/16GntCeg-t8T2bBQXb6UoqdkLlVW1rr9c/view?usp=sharing)
- **Question 3 (Filtering):** [Watch Viva Answer 3](https://drive.google.com/file/d/1bidL4hCGS2vPT6vZRNYmJij7B4jQlEgp/view?usp=sharing)
- **Question 4 (Joins):** [Watch Viva Answer 4](https://drive.google.com/file/d/14jJtIoAKxeriB_rpg8glzWZUNCWf7x-1/view?usp=sharing)

## Technologies Used

- PostgreSQL
- SQL
- diagrams.net (draw.io) – Entity Relationship Diagram (ERD)

```text
├── README.md
└── queries.sql
```
