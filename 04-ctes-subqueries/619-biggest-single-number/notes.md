# 619. Biggest Single Number

- **Pattern:** common table expression (`CTE` + `group by`+ `count` + `max`)
- **Why `CTE`:** store all matching records as cte then select max value from that.
- **Why not `sub-query`:** can't solve max number case after getting count 1 numbers

- **Problem:** (https://leetcode.com/problems/biggest-single-number/)
