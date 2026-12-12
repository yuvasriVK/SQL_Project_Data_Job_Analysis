# Introduction
Dive into the data job market!📊

This project explores the data analyst job market, focusing on top-paying jobs, in-demand skills, and the relationship between high demand and high salaries.

Explore the SQL queries used for this analysis here: [project_sql folder](/project_sql/)

# Background
Driven by a quest to navigate the data analyst job market more effectively I started this project to identify the highest-paying job opportunities, the most in-demand skills, and the skills that offer the best salary potential

The dataset used in this project is from [Luke Barousse's SQL Course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills

### The questions I wanted to answer through my SQl queries:
- 💰 What are the highest-paying Data Analyst jobs?
- 📈What are skills required for these top-paying jobs?
- 📊 What are the most in-demand skills for Data Analysts?
- 🔍 Which skills associated with the highest salaries?
- 🚀 What are the most optimal skills to learn? 

# Tools & Technologies
For my deep dive into the data analyst job market, I harnessed the power of several key tools: 

- **SQL:** The backbone of my analysis, allowing me to query the database and unearth critical insights.  
- **PostgreSQL:** The chosen database management system, ideal for handling the job posting data. 
 - **Visual Studio Code:** My go-to for database management and executing SQL queries. 
 - **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

 # Analysis

 Each query for this project aimed at investigating specific aspects of the data analyst job market. 

 Here's how I approached each question:
29
### 1. Top Paying Data Analyst Jobs To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT job_id, 
    job_title_short,
    job_location, 
    job_schedule_type, 
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM job_postings_fact
LEFT JOIN company_dim on job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short LIKE '%Data Analyst%' AND
    job_location='Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```
### 2. Skills for Top Paying Jobs
 To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
 ```SQL
 WITH top_paying_jobs AS (
    SELECT job_id, 
        job_title_short,
        salary_year_avg,
        name AS company_name
    FROM job_postings_fact
    LEFT JOIN company_dim on job_postings_fact.company_id = company_dim.company_id
    WHERE job_title_short LIKE '%Data Analyst%' AND
        job_location='Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)

SELECT top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim on top_paying_jobs.job_id=skills_job_dim.job_id
INNER JOIN skills_dim on skills_job_dim.skill_id=skills_dim.skill_id
ORDER BY salary_year_avg DESC;
```
### 3. In-Demand Skills for Data Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.
```sql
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
```
### 4.Skills Based on Salary
Exploring the average
salaries associated with different skills revealed which skills are the highest
paying.
```sql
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
```
### 5. Most Optimal Skills to Learn
Combining insights from skill demand and salary data, this query aims to identify the skills that offer both high demand and high average salaries. This helps data analysts prioritize the most valuable skills to learn for career growth and better job opportunities
```sql
WITH skills_demand AS(
    SELECT
        skills_dim.skill_id,
        skills_dim.skills, 
        COUNT(skills_job_dim.job_id)  AS demand_count
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id=skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id=skills_dim.skill_id
    WHERE job_title_short LIKE '%Data Analyst%' AND 
        salary_year_avg IS NOT NULL
        AND job_work_from_home=TRUE
    GROUP BY 
        skills_dim.skill_id
),  average_salary AS(
    SELECT
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg),0) AS avg_salary
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim on job_postings_fact.job_id=skills_job_dim.job_id
    INNER JOIN skills_dim on skills_job_dim.skill_id=skills_dim.skill_id
    WHERE 
        job_title_short LIKE '%Data Analyst%' AND 
        salary_year_avg IS NOT NULL
        AND job_work_from_home=TRUE
    GROUP BY 
        skills_job_dim.skill_id
    )

    SELECT 
        skills_dim.skill_id, skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count, 
        ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary 
    FROM 
        job_postings_fact 
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id 
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id 
    WHERE 
        job_title_short = 'Data Analyst' AND 
        salary_year_avg IS NOT NULL AND 
        job_work_from_home = True 
    GROUP BY 
        skills_dim.skill_id 
    HAVING 
        COUNT(skills_job_dim.job_id) > 10 
    ORDER BY 
        avg_salary DESC, 
        demand_count DESC 
    LIMIT 25;
```

# What I learned
Throughout This Adventure, Here's What I Learned
I've strengthened my SQL toolkit and developed some powerful data analysis skills:
- Advanced SQL Querying: Mastered complex SQL queries, joining multiple tables, using Common Table Expressions (CTEs), and writing subqueries to solve analytical problems.
- Data Aggregation: Gained hands-on experience with GROUP BY and aggregate functions such as COUNT(), AVG(), and ROUND() to summarize and analyze data.
- Analytical Thinking: Improved my ability to translate real-world business questions into meaningful SQL queries and generate actionable insights.
- Data-Driven Decision Making: Learned to identify market trends, analyze salary patterns, and uncover in-demand skills to support career-related decisions.

My goal: Continue strengthening my SQL skills and turn raw data into meaningful insights! 🚀

# Conclusions
### Insights
The analysis revealed several important insights about the Data Analyst job market:

1. Top-Paying Data Analyst Jobs: Remote Data Analyst positions offer a wide salary range, with the highest-paying opportunity reaching $650,000 annually.

2. Skills Required for Top-Paying Jobs: Advanced SQL proficiency is a key requirement in high-paying Data Analyst roles, highlighting its importance for career growth.

3. Most In-Demand Skills: SQL is the most frequently demanded skill in the Data Analyst job market, making it an essential skill for aspiring analysts.

4. Skills Associated with Higher Salaries: Specialized skills such as SVN and Solidity are associated with higher average salaries, indicating the value of niche technical expertise.

5. Optimal Skills for Career Growth: SQL stands out as a highly valuable skill due to its strong market demand. Combining SQL with specialized tools and technologies can help Data Analysts improve their career opportunities and earning potential.

### Closings Thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.