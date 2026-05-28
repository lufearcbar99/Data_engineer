/*
 What are the top paid skills for this role? 
 
 - Calculate the median salary for each skill required oin the data engineer position
 - Focus on remote positions with specidied sallaries 
 - Include the skill frecuency to identifu both salary andd demand 
 
 */
SELECT sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) as median_salary,
    COUNT(jpf.*) as demand_count -- jpf counts the total postings that's why we use this to aggregate 
FROM job_postings_fact as jpf
    INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim as sd ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
GROUP BY sd.skills
HAVING demand_count > 100
ORDER BY median_salary DESC
LIMIT 10;
/*
 ┌───────────┬───────────────┬──────────────┐
 │  skills   │ median_salary │ demand_count │
 │  varchar  │    double     │    int64     │
 ├───────────┼───────────────┼──────────────┤
 │ rust      │      210000.0 │          232 │
 │ terraform │      184000.0 │         3248 │
 │ golang    │      184000.0 │          912 │
 │ spring    │      175500.0 │          364 │
 │ neo4j     │      170000.0 │          277 │
 │ gdpr      │      169616.0 │          582 │
 │ zoom      │      168438.0 │          127 │
 │ graphql   │      167500.0 │          445 │
 │ mongo     │      162250.0 │          265 │
 │ fastapi   │      157500.0 │          204 │
 └───────────┴───────────────┴──────────────┘
 */
-- INSIGHTS 
/*
 1. Terraform offers the best balance of high salary ($184k) and massive market demand (3,248 jobs), making it the strongest overall career skill here.
 2. Rust programming language has the highest salary ($210k) but low demand, indicating a niche, highly specialized market.
 3. Backend and cloud infrastructure skills dominate the list, showing strong industry demand for scalable systems and DevOps expertise.
 4. Golang stands out as a high-value skill with both strong compensation and healthy demand in cloud-native engineering.
 5. Skills like Neo4j and FastAPI likely pay well because they are commonly associated with senior or specialized engineering roles.
 */