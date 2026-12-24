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
        count(*)         OVER w AS authors,
        row_number()     OVER (
            PARTITION BY term_id, attr
            ORDER BY author_hits DESC, author_id
        ) AS rn
    FROM author_term
    WINDOW w AS (PARTITION BY term_id, attr)
),
per_term AS (
    SELECT
        term_id,
        attr,
        max(total_hits) AS total_hits,
        max(authors)    AS authors,

        sum(power(author_hits::numeric / total_hits, 2)) AS hhi,

        -- top 3 authors
        max(author_id)   FILTER (WHERE rn = 1) AS a1_id,
        max(author_hits) FILTER (WHERE rn = 1) AS a1_hits,
        max(author_id)   FILTER (WHERE rn = 2) AS a2_id,
        max(author_hits) FILTER (WHERE rn = 2) AS a2_hits,
        max(author_id)   FILTER (WHERE rn = 3) AS a3_id,
        max(author_hits) FILTER (WHERE rn = 3) AS a3_hits
    FROM ranked
    GROUP BY term_id, attr
)
SELECT
    t.words AS term,
    t.len,
    p.attr,
    p.total_hits,
    p.authors,

    round(p.hhi, 4)                                    AS hhi,
    -- normalized: 0 = perfectly even, 1 = single author; comparable across author counts
    CASE WHEN p.authors > 1
         THEN round((p.hhi - 1.0 / p.authors) / (1 - 1.0 / p.authors), 4)
    END                                                AS hhi_norm,
    round(1 / p.hhi, 2)                                AS effective_authors,

    round(p.a1_hits::numeric / p.total_hits, 3)        AS a1_share,
    a1.name                                            AS a1_name,
    pl1.name                                           AS a1_platform,
    p.a1_hits,

    round(p.a2_hits::numeric / p.total_hits, 3)        AS a2_share,
    a2.name                                            AS a2_name,
    pl2.name                                           AS a2_platform,
    p.a2_hits,

    round(p.a3_hits::numeric / p.total_hits, 3)        AS a3_share,
    a3.name                                            AS a3_name,
    pl3.name                                           AS a3_platform,
    p.a3_hits,

    round(
        (coalesce(p.a1_hits, 0) + coalesce(p.a2_hits, 0) + coalesce(p.a3_hits, 0))::numeric
        / p.total_hits, 3
    )                                                  AS top3_share
FROM per_term p
JOIN term t              ON p.term_id = t.id
JOIN author a1           ON p.a1_id = a1.id
JOIN platform pl1        ON a1.platform_id = pl1.id
LEFT JOIN author a2      ON p.a2_id = a2.id
LEFT JOIN platform pl2   ON a2.platform_id = pl2.id
LEFT JOIN author a3      ON p.a3_id = a3.id
LEFT JOIN platform pl3   ON a3.platform_id = pl3.id
WHERE -- t.len > 2
      p.total_hits >= 50
ORDER BY p.hhi DESC, p.total_hits DESC;
