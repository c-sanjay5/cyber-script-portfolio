SELECT username
FROM login_events
WHERE result = 'Failed';

SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC;

SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC
LIMIT 1;

SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed' 
ORDER BY username;

SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY login_time;

SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY source_ip;

SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY device_name;

SELECT username, result, COUNT(*)
FROM login_events
GROUP BY username, result;

SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed' 
GROUP BY username
HAVING COUNT(*) > 1
ORDER BY failed_attempts DESC;

SELECT *
FROM login_events
WHERE username IN (
    SELECT username
    FROM login_events
    WHERE result = 'Failed'
    GROUP BY username
    HAVING COUNT(*) > 1
)
ORDER BY username, login_time;
