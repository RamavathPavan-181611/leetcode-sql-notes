select *,
    "No" as triangle
from Triangle
where x + y <= z
    or y + z <= x
    or z + x <= y
UNION
select *,
    "Yes" as triangle
from Triangle
where x + y > z
    and y + z > x
    and z + x > y;