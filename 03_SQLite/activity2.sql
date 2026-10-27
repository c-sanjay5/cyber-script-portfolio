SELECT *
FROM login_events
LIMIT 5;

SELECT COUNT(*) AS total_events
FROM login_events;

SELECT result, COUNT(*) AS total
FROM login_events
GROUP BY result;