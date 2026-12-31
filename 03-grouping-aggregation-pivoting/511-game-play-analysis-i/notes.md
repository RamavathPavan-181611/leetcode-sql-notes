# 511. Game Play Analysis I

- **Pattern:** Grouping and Aggregation(`min` + `Group by`)
- **Why `min`:** it gives least date from all records.
- **Why not `just group by`:** it may works but records are not stored in sorted fashion then we get wrong results.

- **alternative** we can solve this using subqueries and window function.

- **Problem:** (https://leetcode.com/problems/game-play-analysis-i/)
