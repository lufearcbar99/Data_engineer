/* 
 What are the top 10 on demand skills for this role?
 - Identify top 10 in demand skills for data engineers
 - Focus on remote job postings 
 */
SELECT sd.skills,
    COUNT(jpf.*) as demand_count -- jpf counts the total postings that's why we use this to aggregate 
FROM job_postings_fact as jpf
    INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim as sd ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 10;
/*
 ┌────────────┬──────────────┐
 │   skills   │ demand_count │
 │  varchar   │    int64     │
 ├────────────┼──────────────┤
 │ sql        │        29221 │
 │ python     │        28776 │
 │ aws        │        17823 │
 │ azure      │        14143 │
 │ spark      │        12799 │
 │ airflow    │         9996 │
 │ snowflake  │         8639 │
 │ databricks │         8183 │
 │ java       │         7267 │
 │ gcp        │         6446 │
 └────────────┴──────────────┘
 */