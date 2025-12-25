SELECT entiti_id, code_id, MIN(Number_rabies) AS min_num_rabies, MAX(Number_rabies) AS max_num_rabies, 
	SUM(Number_rabies) AS sum_num_rabies, AVG(Number_rabies) AS avg_num_rabies
FROM infectious_cases
WHERE Number_rabies <>''
GROUP BY entiti_id, code_id
ORDER BY avg_num_rabies DESC
LIMIT 10;