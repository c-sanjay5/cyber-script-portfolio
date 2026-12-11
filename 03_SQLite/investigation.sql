/* This query retrieves all usernames that have failed login attempts */
SELECT username
FROM login_events
WHERE result = 'Failed';

/* This query retrieves the count of failed login attempts for each username */
SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC;

/* This query retrieves the username with the highest number of failed login attempts */
SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC
LIMIT 1;

/* This query retrieves the details of all failed login attempts, ordered by username */
SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed' 
ORDER BY username;

/* This query retrieves the details of all failed login attempts, ordered by login time */
SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY login_time;

/* This query retrieves the details of all failed login attempts, ordered by source IP */
SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY source_ip;

/* This query retrieves the details of all failed login attempts, ordered by device name */
SELECT username, login_time, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY device_name;

/* This query retrieves the count of successful and failed login attempts for each username */
SELECT username, result, COUNT(*)
FROM login_events
GROUP BY username, result;

/* This query retrieves the count of failed login attempts for each username in descending order */
SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed' 
GROUP BY username
HAVING COUNT(*) > 1
ORDER BY failed_attempts DESC;

/* This query retrieves the details of all login attempts for usernames that have more than one failed login attempt, ordered by username and login time */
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

/* This query identifies usernames with both successful and failed login attempts */
SELECT username
FROM login_events
WHERE result IN ('Failed', 'Success')
GROUP BY username
HAVING COUNT(DISTINCT result) = 2;
