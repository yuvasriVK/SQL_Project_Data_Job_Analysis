SELECT 
    COUNT(job_id) AS number_of_job,
    CASE 
        WHEN salary_year_avg > 900000 THEN 'High Salary'
        WHEN salary_year_avg BETWEEN 50000 AND 900000 THEN 'Standard Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM job_postings_fact
WHERE job_title_short LIKE '%Data Analyst%'
GROUP BY salary_category
ORDER BY number_of_job DESC;