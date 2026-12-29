# 196. Delete Duplicate Emails

- **Pattern:** deletion (`DELETE` + `SELF-JOIN`)
- **Why `SELF-JOIN`:** used and removes the second occurance with same email.
- **Why not `min(id)`:** once the "from" statement is used with "select" then it works with "from" of "delete".

- **Problem:** (https://leetcode.com/problems/delete-duplicate-emails/)
