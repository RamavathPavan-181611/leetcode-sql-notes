# 181. Employees Earning More Than Their Managers

- **Pattern:** Joins (`SELF-JOIN` + `Conditional`)
- **Why `Self-join`:** join with itself with mapping mangerid and salary condition. So left table for employees and Right table for managers
- **Why not `sub-queries`:** it fails to get data from employees own manager, but can solve overall like:
  `select name as Employee from Employee
where managerId is not NULL and salary > (select min(salary) from Employee
where managerId is NULL)`.

- **Problem:** (https://leetcode.com/problems/employees-earning-more-than-their-managers/)
