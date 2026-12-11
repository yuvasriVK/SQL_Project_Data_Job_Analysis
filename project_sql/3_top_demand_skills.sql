/* To solve: What are the most demand skills for Data Analyst jobs in the company? 
    - join job postings to inner join table similar to query 2
    -indentify the top 5 in demand skills for data analysts
    -focus on all job postings
    -why? retirives the top 5 skills with the highest demand in job market
    providing all insights into the most valuable skills for job seekers*/

SELECT skills,
       COUNT(skills_job_dim.job_id)  AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim on job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id=skills_dim.skill_id
WHERE job_title_short LIKE '%Data Analyst%' AND
    job_work_from_home=TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;

 