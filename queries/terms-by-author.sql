
SELECT
    t.words AS term,
    t.len,
    x.attr,
    x.hits
FROM (
    SELECT
        f.term_id,
        c.attr,
        -- date_trunc('month', c.day) AS day,
        sum(f.hits) AS hits
        -- count(DISTINCT ca.author_id) AS authors,
        -- sum(f.hits) FILTER (WHERE ast.sentences_tp >= 20) AS hits_nt,
        -- count(DISTINCT ca.author_id) FILTER (WHERE ast.sentences_tp >= 20) AS authors_nt,
        -- count(DISTINCT c.community_id) AS communities
    FROM frequency f
    JOIN context_author ca ON f.context_author_id = ca.id
    JOIN context c ON ca.context_id = c.id
	JOIN author a ON ca.author_id = a.id
    -- JOIN author_stats ast ON ca.author_id = ast.author_id
	WHERE 
		a.name = 'gregdan3'
    GROUP BY
	    ca.author_id,
        f.term_id,
        c.attr
        -- date_trunc('month', c.day)
) x
JOIN term t ON x.term_id = t.id
WHERE x.hits >= 20 AND x.attr = 'All' AND len > 2
ORDER BY len asc, attr asc, hits desc
;
