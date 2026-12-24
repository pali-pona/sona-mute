select
    date_trunc('day', m.postdate) as date,
    sum(s.len) as words,
    sum(s.len) filter (where ms.score >= 0.8) as tp_words,
    count(1) as sents,
    count(1) filter (where ms.score >= 0.8) as tp_sents,
    count(distinct m.id) as msgs,
    count(distinct m.id) filter (where ms.score >= 0.8) as tp_msgs,
    count(distinct m.author_id) as authors,
    count(distinct m.author_id) filter (where ms.score >= 0.8) as tpt_authors
from
    message m
join community c on m.community_id = c.id
join message_sentence ms on m.id = ms.message_id
join sentence s on s.id = ms.sentence_id
where
    m.platform_id = 1
    and c.orig_id = '00000000-0000-0000-042e-b5a43bc40015' -- ma pona
    and m.container_id = 301377942062366741
    and is_counted
    and m.postdate >= '2025-01-01'
    and m.postdate <= '2027-01-01'
group by date_trunc('day', m.postdate)
order by date asc;
