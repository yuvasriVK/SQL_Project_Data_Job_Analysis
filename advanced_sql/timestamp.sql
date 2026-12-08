SELECT job_schedule_type,
AVG(salary_year_avg) AS avg_salary_year,
    AVG(salary_hour_avg) AS avg_salary_hour
FROM job_postings_fact
WHERE job_posted_date> '2020-06-01'
GROUP BY job_schedule_type;


SELECT 
    EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS date_month,
    COUNT(job_id) AS job_count
FROM job_postings_fact 
WHERE EXTRACT(YEAR FROM job_posted_date) ='2023'
GROUP BY date_month
ORDER BY date_month;


SELECT DISTINCT
    companies.name AS company_name
FROM job_postings_fact AS job_postings
INNER JOIN company_dim AS companies
    ON job_postings.company_id = companies.company_id
WHERE job_postings.job_health_insurance = TRUE
    AND EXTRACT(YEAR FROM job_postings.job_posted_date) = 2023
    AND EXTRACT(QUARTER FROM job_postings.job_posted_date) = 2;
