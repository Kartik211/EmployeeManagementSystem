-- 1️⃣ List all employees with their department names
SELECT e.EmpName, e.Email, d.DeptName
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID;

-- 2️⃣ Find employees who joined after 2022
SELECT EmpName, JoiningDate
FROM Employee
WHERE YEAR(JoiningDate) > 2022;

-- 3️⃣ Show average salary per department
SELECT d.DeptName, AVG(e.Salary) AS AvgSalary
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName;

-- 4️⃣ Find highest paid employee
SELECT EmpName, Salary
FROM Employee
ORDER BY Salary DESC
LIMIT 1;
