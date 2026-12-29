# 197. Rising Temperature

- **Pattern:** Date time logic(`DATEDIFF` + `self join`)
- **Why `DATEDIFF`:** to find next day with datediff = 1
- **Why not `basic subtraction`:** fails with end dates like 31 to 01

- **Problem:** (https://leetcode.com/problems/rising-temperature/)
