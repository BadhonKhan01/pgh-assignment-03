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

- **Repository:** [View GitHub Repository](YOUR_GITHUB_REPOSITORY_URL)
- **README.md:** [View README](YOUR_README_URL)
- **SQL Queries:** [View queries.sql](YOUR_QUERIES_URL)

### 2. Entity Relationship Diagram (ERD)

- **ERD Diagram:** [View ERD](YOUR_ERD_URL)

### 3. Viva Videos

All four viva answers are available through the following video links.

- **Question 1:** [Watch Viva Answer 1](YOUR_VIDEO_1_URL)
- **Question 2:** [Watch Viva Answer 2](YOUR_VIDEO_2_URL)
- **Question 3:** [Watch Viva Answer 3](YOUR_VIDEO_3_URL)
- **Question 4:** [Watch Viva Answer 4](YOUR_VIDEO_4_URL)

## Technologies Used

- PostgreSQL
- SQL
- diagrams.net (draw.io) – Entity Relationship Diagram (ERD)

```text
├── README.md
└── queries.sql
```
