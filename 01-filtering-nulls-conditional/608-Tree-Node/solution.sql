with shownNode as (
    select Distinct t1.id
    from Tree t1
        Join Tree t2 on t1.id = t2.p_id
)
select id,
    'Root' as type
from Tree
where p_id is NULL
UNION
select id,
    'Inner' as type
from Tree
where p_id is not NULL
    and id in (
        select id
        from shownNode
    )
UNION
select id,
    'Leaf' as type
from Tree
where p_id is not NULL
    and id not in (
        select id
        from shownNode
    );