# 627. Swap Sex of Employees

- **Pattern:** dml data hygiene(`UPDATE` + `CASE `+`when`)
- **Why `CASE`:** with case we can use when keyword check the multiple conditions and modify them.
- **Why not `where`:** when can use where keyword to modify only column at time multiple not possible.
  Like `sex = 'm' where sex = 'f'`.
- **alternative** . using IIF as `sex = IIF('m'=sex, 'f', 'm')`

- **Problem:** (https://leetcode.com/problems/swap-sex-of-employees/)
