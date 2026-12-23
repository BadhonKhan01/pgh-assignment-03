-- Query 1
SELECT b.id as booking_id, u.name as attendee_name, e.id as event_id, e.title as event_title, b.tickets_booked, b.total_price, b.status
FROM bookings as b 
INNER JOIN users as u ON b.attendee_id = u.id
INNER JOIN events as e ON b.event_id = e.id 
ORDER BY b.id ASC;

-- Query 2
SELECT e.id as event_id, e.title, e.category
FROM events as e
WHERE NOT EXISTS (SELECT 1 FROM bookings as b WHERE b.event_id = e.id)
ORDER BY e.id ASC;

-- Query 3
SELECT id as event_id, title, available_seats, price
FROM events
WHERE category = 'tech' AND available_seats > 0 AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC;

-- Query 4
SELECT e.id as event_id, e.title, count(b.id) as confirmed_bookings, sum(b.tickets_booked) as tickets_sold, sum(b.total_price) as revenue
FROM events as e
INNER JOIN bookings as b ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id HAVING count(b.id) > 2
ORDER BY revenue DESC, event_id ASC;