SELECT name AS company_name  
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE salary_year_avg >100000 AND job_title_short 'Data Analyst'
    ORDER BY salary_year_avg
)

/*Level 2 – Intermediate
Question 4. Find all job postings where the salary is greater than the average salary of all job postings.

Question 5. Find the names of companies that have posted at least one remote job.

Hint: Look at job_work_from_home.

Question 6. Find job postings that offer a salary greater than the average salary for jobs with the same job title.*/

SELECT *
FROM job_postings_fact
WHERE salary_year_avg >
    (
        SELECT AVG(salary_year_avg)
        FROM job_postings_fact
    )

SELECT name AS company_name
FROM company_dim
WHERE company_id IN(
    SELECT company_id
    FROM job_postings_fact
    WHERE job_work_from_home=true
)

