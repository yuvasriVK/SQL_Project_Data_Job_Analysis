/*To solve: What are the top skills based on salary?
    -look at the average salary associated with each skill for data analyst positions
    -focuses on roles with specified salaries, regardless of location
    -Why? it reveals how different skills impact salary levels for data analysts
    and helps indentify the most financially rewarding skills to acquire or improve*/

SELECT skills,
       ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id=skills_dim.skill_id
WHERE job_title_short LIKE '%Data Analyst%' AND salary_year_avg IS NOT NULL
    ----AND job_work_from_home=TRUE
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25; 