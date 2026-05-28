/*
 What are the most optimal skills for Data Engineers balancing both salary and demand?
 
 - Create a ranking column that combines demand and salary to identify the most valuable skills
 - Focus on remote Data Engineers positions with sspecified salaries 
 
 */
SELECT sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) as median_salary,
    COUNT(jpf.*) as demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) as ln_demand,
    ROUND(
        MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)) / 1000000,
        2
    ) as optimal_score
FROM job_postings_fact as jpf
    INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim as sd ON sd.skill_id = sjd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100
ORDER BY optimal_score DESC
LIMIT 10;
/*
 ┌───────────┬───────────────┬──────────────┬───────────┬───────────────┐
 │  skills   │ median_salary │ demand_count │ ln_demand │ optimal_score │
 │  varchar  │    double     │    int64     │  double   │    double     │
 ├───────────┼───────────────┼──────────────┼───────────┼───────────────┤
 │ terraform │      184000.0 │          193 │       5.3 │          0.97 │
 │ python    │      135000.0 │         1133 │       7.0 │          0.95 │
 │ aws       │      137320.0 │          783 │       6.7 │          0.91 │
 │ sql       │      130000.0 │         1128 │       7.0 │          0.91 │
 │ airflow   │      150000.0 │          386 │       6.0 │          0.89 │
 │ spark     │      140000.0 │          503 │       6.2 │          0.87 │
 │ kafka     │      145000.0 │          292 │       5.7 │          0.82 │
 │ snowflake │      135500.0 │          438 │       6.1 │          0.82 │
 │ azure     │      128000.0 │          475 │       6.2 │          0.79 │
 │ java      │      135000.0 │          303 │       5.7 │          0.77 │
 └───────────┴───────────────┴──────────────┴───────────┴───────────────┘
 */
-- INSGIHTS 
/*
 1. Terraform stands out for value — It has the highest median salary ($184k) with relatively low competition/demand volume, giving it the top optimal score (0.97).
 2. Python and SQL dominate the market — Both have the highest demand counts (~1,130 jobs), showing they are foundational skills across data and cloud roles.
 3. Cloud skills are highly rewarded — AWS, Azure, and Terraform all rank strongly, confirming cloud infrastructure expertise remains a major hiring priority.
 4. Data engineering tools are premium skills — Airflow, Spark, Kafka, and Snowflake all command salaries above or near $140k, indicating strong demand for scalable data pipeline expertise.
 5. High demand doesn’t always mean highest pay — Python and SQL have massive demand but lower salaries than Terraform, suggesting niche infrastructure skills can deliver better compensation leverage.
 */