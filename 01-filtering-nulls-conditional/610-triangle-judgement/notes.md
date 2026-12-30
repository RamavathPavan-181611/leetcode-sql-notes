# 610. Triangle Judgement

- **Pattern:** conditional using (`condition` + `UNION`)
- **Why `where + or for NO case`:** if one case is correct then it not create a triangle.
- **Why not `where + or for YES case`:** to be a triangle it all possible sides follow this condition.
  `side1+side2 > side3 and side2+side3 > side1 and side3+side1 > side2`

- **alternative** try to find the alternative solution which it optimal to this.

- **Problem:** (https://leetcode.com/problems/triangle-judgement/)
