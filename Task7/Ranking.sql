SELECT 
    Name,
    Department,
    Salary,

    ROW_NUMBER() OVER (
        PARTITION BY Department 
        ORDER BY Salary DESC
    ) AS RowNum,

    RANK() OVER (
        PARTITION BY Department 
        ORDER BY Salary DESC
    ) AS RankNum,

    DENSE_RANK() OVER (
        PARTITION BY Department 
        ORDER BY Salary DESC
    ) AS DenseRank,

    LAG(Salary) OVER (
        PARTITION BY Department 
        ORDER BY Salary DESC
    ) AS PrevSalary,

    LEAD(Salary) OVER (
        PARTITION BY Department 
        ORDER BY Salary DESC
    ) AS NextSalary

FROM Employees;
