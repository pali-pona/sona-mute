with filtered_messages as (
    select
        m.id,
        m.postdate,
        m.community_id,
        c.name as community_name
    from
        message m
    join community c on m.community_id = c.id
    where
        m.platform_id = 1
        and c.orig_id in (
            '00000000-0000-0000-042e-b5a43bc40015', -- ma pona
            '00000000-0000-0000-0d73-f3bb0cc28000', -- kama sona
            '00000000-0000-0000-0ce6-528017021016', -- mtpvr
            '00000000-0000-0000-10c5-c91492802046', -- ma mun
            '00000000-0000-0000-0daa-348b83c21064', -- ma ante pi ijo ante
            '00000000-0000-0000-0e61-f05d5384401e', -- ma unpa pi toki unpa
            '00000000-0000-0000-0fc7-9e260b04007c'  -- kulupu epiku
        )
        and m.postdate >= '2022-01-01'
        and m.postdate < '2024-01-01'
        and m.score >= 0.8
        and m.is_counted
),

top_communities as (
    select community_id
    from
        filtered_messages
    group by
        community_id
    order by
        count(distinct id) desc
    limit 40 -- Adjust N here
)

select
    date_trunc('week', fm.postdate) as date,
    case
        when tc.community_id is null then 'other'
        else fm.community_name
    end as community,
    count(distinct fm.id) as msgs
from
    filtered_messages fm
left join top_communities tc on fm.community_id = tc.community_id
group by
    date_trunc('week', fm.postdate),
    case
        when tc.community_id is null then 'other'
        else fm.community_name
    end
order by
    date asc,
    community asc;
