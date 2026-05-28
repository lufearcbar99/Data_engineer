-- LEFT JOIN
SELECT jpf.*,
    cd.*
FROM job_postings_fact as jpf
    LEFT JOIN company_dim as cd ON jpf.company_id = cd.company_id
LIMIT 14;
SELECT jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
FROM job_postings_fact as jpf
    LEFT JOIN company_dim as cd ON jpf.company_id = cd.company_id
LIMIT 14;
-- RIGHT JOIN 
SELECT jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
FROM job_postings_fact as jpf
    RIGHT JOIN company_dim as cd ON jpf.company_id = cd.company_id
LIMIT 14;
-- INNER JOIN 
SELECT jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
FROM job_postings_fact as jpf
    INNER JOIN company_dim as cd ON jpf.company_id = cd.company_id
LIMIT 14;
-- FULL OUTER JOIN 
SELECT jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
FROM job_postings_fact as jpf
    FULL OUTER JOIN company_dim as cd ON jpf.company_id = cd.company_id
LIMIT 14;
-- EXMAPLE
SELECT jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    -- sjd.skills
FROM job_postings_fact as jpf
    LEFT JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
    LEFT JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
LIMIT 14;
-- INNER CHANGES
SELECT jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    -- sjd.skills
FROM job_postings_fact as jpf
    INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
LIMIT 14;