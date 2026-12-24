WITH top_containers AS (
    SELECT
        m.container_id,
        c.name AS community,
        count(DISTINCT m.id) AS total_msgs
    FROM
        message m
    JOIN community c ON m.community_id = c.id
    JOIN message_sentence ms ON m.id = ms.message_id
    WHERE
        m.platform_id = 1
        AND c.name IN ('ma pona pi toki pona', 'kama sona', 'ma mun')
        AND is_counted
        AND m.postdate >= '2025-01-01'
        AND m.postdate < '2026-08-01'
    GROUP BY
        m.container_id, c.name
    ORDER BY
        total_msgs DESC
    LIMIT 25
)

SELECT
    date_trunc('week', m.postdate) AS date,
    m.container_id::text || ' (' || c.name || ')' AS container,
    count(DISTINCT m.id) AS msgs
FROM
    message m
JOIN community c ON m.community_id = c.id
JOIN message_sentence ms ON m.id = ms.message_id
JOIN top_containers tc ON tc.container_id = m.container_id
WHERE
    m.platform_id = 1
    AND c.name IN ('ma pona pi toki pona', 'kama sona', 'ma mun')
    AND is_counted
    AND m.postdate >= '2025-01-01'
    AND m.postdate < '2026-08-01'
GROUP BY
    date_trunc('week', m.postdate),
    m.container_id,
    c.name
ORDER BY
    date ASC,
    container ASC;
