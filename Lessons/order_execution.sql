/* 
Find the Top 10 compaanies from posting jobs 
Limit this to USA
Just companies with over 3000 posts 
*/

-- EXPLAIN to know this query is being executed 
-- EXPLAIN ANALYZE to do the same but the query is executed 

EXPLAIN ANALYZE
SELECT cd.name as company_name,
    COUNT(jpf.*) AS posting_count 
FROM job_postings_fact AS jpf
LEFT JOIN  company_dim as cd ON
    jpf.company_id =cd.company_id
WHERE job_country = 'United States' 
GROUP BY cd.name
HAVING COUNT(jpf.*) > 3000
ORDER BY posting_count DESC
LIMIT  10;