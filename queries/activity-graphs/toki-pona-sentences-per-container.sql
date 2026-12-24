with filtered_sentences as (
    select
        m.postdate,
        m.container_id,
        c.name as community_name
    from
        message m
    join community c on m.community_id = c.id
    join message_sentence ms on ms.message_id = m.id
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
        and ms.score >= 0.8
        and m.is_counted
        and m.container_id not in (
            417760309173026819,
            617963848342700042,
            826658802358550539
        )
),

top_containers as (
    select container_id
    from
        filtered_sentences
    group by
        container_id
    order by
        count(*) desc
    limit 40 -- Adjust N here
)

select
    date_trunc('week', fs.postdate) as date,
    case
        when tc.container_id is null then 'other'
        else case fs.container_id
            when 990793063142146168 then 'toki moku-tpt'
            when 1223297472160333874 then 'toki tawa-tpt'
            when 1265957890292973578 then 'soweli en kasi-tpt'
            when 716768435081576448 then 'musi-tpt'
            when 716768624085303297 then 'nasin-tpt'
            when 882286300886073364 then 'practice-toki-pona-tpt'
            when 316063418253705229 then 'toki pona taso'
            when 828474497865744444 then 'sona kulupu'
            when 1121891991773515787 then 'toki pi sona kulupu'
            when 912286596517220363 then 'toki pi sona kulupu (archived thread)'
            when 855606223565881374 then 'portguese channel (not thread)'
            when 1135415999236157561 then 'musi pi nimi wan (thread)'
            when 1290849239097937992 then 'sitelen kasi (archived)'
            when 716768591864791100 then 'toki pona taso kin (archived)'
            when 599425964325470209 then 'tomo toki ante (archived)'
            when 545467374254555137 then 'tomo toki pini ante (archived)'
            when 301377942062366741 then 'toki ale'
            when 875761526642978897 then 'toki ali'
            when 375591429608570881 then 'sona musi'
            when 340307145373253642 then 'pali musi'
            when 786465621898297424 then 'toki moku (ijo ante, archived)'
            when 801813222239633508 then 'toki nanpa (ijo ante, archived)'
            when 1345922095715975211 then 'ante toki'
            when 994960433951801374 then 'pali nanpa'
            when 817511892733788165 then 'toki toki'
            when 599425762990358528 then 'ijo ante'
            when 787017445285036052 then 'luka pona'
            when 787930956219940884 then 'ijo ante kin (archived)'
            when 301378960468738050 then 'learn toki pona 1'
            when 866767564335874068 then 'learn toki pona 2'
            when 337299887869657090 then 'musi manka'
            when 700124625618862181 then 'wile kulupu'
            when 733009134856699924 then 'sitelen pona'
            when 743671414376366092 then 'musi'
            when 771570803870531585 then 'toki lawa'
            when 1125266164646432799 then 'suno pi toki pona'
            when 816103121121837057 then 'nasin'
            when 851665652452556840 then 'tomo toki'
            when 969389794851446835 then 'kama sona - general'
            when 1208593166182260768 then 'ma mun - ale'
            else concat(fs.community_name, ' - ', cast(fs.container_id as text))
        end
    end as community,
    count(*) as sentences
from
    filtered_sentences fs
left join top_containers tc on fs.container_id = tc.container_id
group by
    date_trunc('week', fs.postdate),
    community
order by
    date asc,
    community asc;
