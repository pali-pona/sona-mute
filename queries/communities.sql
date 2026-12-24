WITH top_communities AS (
    SELECT community_name
    FROM monthly_community_stats m
    WHERE
        date >= '2025-01-01'
        AND date < '2026-08-01'
    GROUP BY community_name
    ORDER BY SUM(pct_sentences_tp) DESC
    LIMIT 40
)

SELECT
    date,
    community_name,
    pct_sentences_tp
FROM monthly_community_stats m
WHERE
    date >= '2025-01-01'
    AND date < '2026-08-01'
    AND community_name IN (SELECT community_name FROM top_communities)
ORDER BY date ASC, community_name ASC;
