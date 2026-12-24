WITH author_term AS (
    SELECT
        f.term_id,
        c.attr,
        ca.author_id,
        sum(f.hits) AS author_hits
    FROM frequency f
    JOIN context_author ca ON f.context_author_id = ca.id
    JOIN context c ON ca.context_id = c.id
    WHERE c.attr = 'All'
    GROUP BY f.term_id, c.attr, ca.author_id
),

ranked AS (
    SELECT
        term_id,
        attr,
        author_id,
        author_hits,
        sum(author_hits) OVER w AS total_hits,
        count(*) OVER w AS authors,
        row_number() OVER (
            PARTITION BY term_id, attr
            ORDER BY author_hits DESC
        ) AS rn
    FROM author_term
    WINDOW w AS (PARTITION BY term_id, attr)
)

SELECT
    t.words AS term,
    t.len,
    r.attr,
    a.name AS top_author,
    r.author_hits,
    r.total_hits,
    round(r.author_hits::numeric / r.total_hits, 3) AS share,
    r.authors
FROM ranked r
JOIN term t ON r.term_id = t.id
JOIN author a ON r.author_id = a.id
WHERE
    r.rn = 1
    AND t.len > 2
    AND r.author_hits >= 20
    AND r.total_hits >= 50
    AND r.author_hits::numeric / r.total_hits >= 0.5
ORDER BY share DESC, total_hits DESC;
