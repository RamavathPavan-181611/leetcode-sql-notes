# 627. Swap Sex of Employees

- **Pattern:** dml data hygiene(`UPDATE` + `CASE `+`when`)
- **Why `CASE`:** with case we can use when keyword check the multiple conditions and modify them.
- **Why not `where`:** it is not possible to apply multiple conditions once.
  Like `sex = 'm' where sex = 'f'`.
- **alternative** . using IIF as `sex = IIF('m'=sex, 'f', 'm')`

- **Problem:** (https://leetcode.com/problems/swap-sex-of-employees/)
