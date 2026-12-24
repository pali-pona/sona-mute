select
    date_trunc('week', m.postdate) as date,
    case m.container_id
        -- when 990793063142146168  then 'toki moku'
        -- when 1223297472160333874 then 'toki tawa'
        when 1265957890292973578 then 'soweli en kasi'
        when 716768435081576448 then 'musi'
        -- when 716768624085303297  then 'nasin'
        -- when 882286300886073364  then 'practice'
        -- when 316063418253705229  then 'toki pona taso'
        when 828474497865744444 then 'sona kulupu'
        when 1121891991773515787 then 'toki pi sona kulupu'
        -- when 1290849239097937992 then 'sitelen kasi (archived)'
        -- when 716768591864791100  then 'toki pona taso kin (archived)'
        -- when 301377942062366741 then 'toki ale'
        -- when 875761526642978897 then 'toki ali'
        when 375591429608570881 then 'sona musi'
        when 340307145373253642 then 'pali musi'
        when 1345922095715975211 then 'ante toki'
        when 994960433951801374 then 'pali nanpa'
        when 817511892733788165 then 'toki toki'
        when 599425762990358528 then 'ijo ante'
        when 1208593166182260768 then 'ma mun - ale'
    end as community,
    count(distinct m.id) as msgs
from
    message m
where
    m.platform_id = 1
    and m.container_id in (
        -- 990793063142146168,
        -- 1223297472160333874,
        1265957890292973578,
        716768435081576448,
        -- 716768624085303297,
        -- 882286300886073364,
        -- 316063418253705229,
        828474497865744444,
        1121891991773515787,
        -- 1290849239097937992,
        -- 716768591864791100,
        -- 301377942062366741,
        -- 875761526642978897,
        375591429608570881,
        340307145373253642,
        1345922095715975211,
        994960433951801374,
        817511892733788165,
        599425762990358528,
        1208593166182260768
    )
    and m.postdate >= '2023-01-01'
    and m.postdate < '2026-12-01'
    and (
        -- Only qualified messages in these channels
        (m.container_id in (
            828474497865744444,
            1121891991773515787,
            301377942062366741,
            875761526642978897,
            375591429608570881,
            340307145373253642,
            1345922095715975211,
            994960433951801374,
            817511892733788165,
            599425762990358528
        ) and m.score >= 0.8)

        -- Unqualified message counts in all remaining channels
        or m.container_id not in (
            828474497865744444,
            1121891991773515787,
            301377942062366741,
            875761526642978897,
            375591429608570881,
            340307145373253642,
            1345922095715975211,
            994960433951801374,
            817511892733788165,
            599425762990358528
        )
    )
group by
    date_trunc('week', m.postdate),
    community
order by
    date asc,
    community asc;
