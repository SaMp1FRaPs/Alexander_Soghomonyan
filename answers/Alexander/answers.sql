-- What is the total revenue for each room?

SELECT
    r.id,
    r.name,
    COALESCE(SUM(t.price), 0) AS total_revenue
FROM rooms AS r
LEFT JOIN sessions AS s
    ON r.id = s.room_id
LEFT JOIN tickets AS t
    ON s.id = t.session_id
GROUP BY r.id, r.name
ORDER BY total_revenue DESC;

-- Guess who made it? Me! The Alex LMAO.




-- What is the total revenue for each room?

SELECT
    r.id,
    r.name,
    COALESCE(SUM(t.price), 0) AS total_revenue
FROM rooms AS r
LEFT JOIN sessions AS s
    ON r.id = s.room_id
LEFT JOIN tickets AS t
    ON s.id = t.session_id
GROUP BY r.id, r.name
ORDER BY total_revenue DESC;


-- Guess who made it? Me! The Alex LMAO.





-- Which genre has the longest average film duration?


SELECT
    genre,
    AVG(duration) AS avg_duration
FROM movies
WHERE genre IS NOT NULL
  AND duration IS NOT NULL
GROUP BY genre
ORDER BY avg_duration DESC
LIMIT 1;

-- Guess who made it? Me! The Alex LMAO.