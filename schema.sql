CREATE TABLE events (
  event_id INTEGER PRIMARY KEY,
  event_name VARCHAR(120) NOT NULL,
  event_date DATE NOT NULL,
  capacity INTEGER NOT NULL
);

CREATE TABLE participants (
  participant_id INTEGER PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(120)
);

CREATE TABLE registrations (
  registration_id INTEGER PRIMARY KEY,
  event_id INTEGER REFERENCES events(event_id),
  participant_id INTEGER REFERENCES participants(participant_id),
  attended BOOLEAN DEFAULT FALSE
);

INSERT INTO events VALUES (1, 'Java Workshop', '2026-05-10', 50), (2, 'SQL Bootcamp', '2026-05-20', 40);
INSERT INTO participants VALUES (1, 'Sanjay M', 'sanjay@example.com'), (2, 'Anita R', 'anita@example.com');
INSERT INTO registrations VALUES (1, 1, 1, TRUE), (2, 1, 2, FALSE), (3, 2, 2, TRUE);

SELECT e.event_name,
       COUNT(r.registration_id) AS registrations,
       SUM(CASE WHEN r.attended THEN 1 ELSE 0 END) AS attended_count
FROM events e
LEFT JOIN registrations r ON r.event_id = e.event_id
GROUP BY e.event_name;
