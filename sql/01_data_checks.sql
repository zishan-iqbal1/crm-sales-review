-- import checks
SELECT * 
FROM accounts;

SELECT * 
FROM products;

SELECT * 
FROM sales_pipeline;

SELECT * 
FROM sales_teams;

-- Row counts
SELECT COUNT(*) AS accounts 
FROM accounts; -- 85 rows, matching CSV

SELECT COUNT(*) AS products 
FROM products; -- 7 rows, matching CSV

SELECT COUNT(*) AS opportunities
FROM sales_pipeline; -- 8800 rows, matching CSV

SELECT COUNT(*) AS sales_agents
FROM sales_teams; -- 35 rows, matching CSV

-- duplicate checks
SELECT COUNT(DISTINCT account) AS unique_accounts 
FROM accounts; -- 85 rows

SELECT COUNT(DISTINCT product) AS unique_products 
FROM products; -- 7 rows

SELECT COUNT(DISTINCT opportunity_id) AS unique_opportunities
FROM sales_pipeline; -- 8800 rows

SELECT COUNT(DISTINCT sales_agent) AS unique_sales_agents
FROM sales_teams; -- 35 rows

-- date checks
SELECT deal_stage, 
		COUNT(*) AS deal_count,
		SUM(close_value) as deal_value
FROM sales_pipeline
GROUP BY deal_stage; -- Won (4238, 10005534); Prospecting (500, null), Lost (2473, 0), Engaging (1589, null)

SELECT COUNT(*)
FROM sales_pipeline
WHERE (deal_stage = 'Won')
	AND (close_date IS NULL
	OR engage_date IS NULL); -- 0 affected rows

SELECT COUNT(*)
FROM sales_pipeline
WHERE (deal_stage = 'Engaging')
	AND (engage_date IS NULL
	OR close_date IS NOT NULL); -- 0 affected rows

SELECT COUNT(*) 
FROM sales_pipeline
WHERE deal_stage = 'Prospecting'
	AND engage_date IS NOT NULL; -- 0 affected rows

-- close value checks
SELECT *
FROM sales_pipeline 
WHERE deal_stage = 'Won'
	AND (close_value IS NULL
	OR close_value = 0); -- 0 rows with close value of NULL or 0 for won deals

SELECT * 
FROM sales_pipeline
WHERE deal_stage = 'Lost'
	AND (engage_date IS NULL
	OR close_date IS NULL); -- 0 rows with NULL engage or close date for lost deals.

SELECT *
FROM sales_pipeline
WHERE deal_stage = 'Lost'
	AND (close_value IS NULL
	OR close_value > 0); -- 0 rows with null or greater than 0 close value

SELECT *
FROM sales_pipeline
WHERE deal_stage = 'Prospecting'
	AND close_value = 0; -- 0 rows with close value of 0 for prospecting deals

SELECT *
FROM sales_pipeline
WHERE deal_stage = 'Engaging'
	AND close_value = 0; -- 0 rows with close value of 0 for engaged deals

-- date ranges
SELECT * 
FROM sales_pipeline
WHERE close_date < engage_date; -- 0 rows with engage date after close date

SELECT *
FROM sales_pipeline
ORDER BY engage_date ASC
LIMIT 1; -- 20/10/2016, first engage date

SELECT *
FROM sales_pipeline
WHERE engage_date IS NOT NULL
ORDER BY engage_date DESC
LIMIT 1; -- 27/12/2017, last engage date

SELECT *
FROM sales_pipeline
ORDER BY close_date ASC
LIMIT 1; -- 01/03/2017, first close date

SELECT *
FROM sales_pipeline
WHERE close_date IS NOT NULL
ORDER BY close_date DESC
LIMIT 1; -- 31/12/2017, last close date 

SELECT COUNT(*),
	EXTRACT('month' FROM close_date) AS month_closed
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY month_closed
ORDER BY month_closed ASC; -- March to December, 4238 closed deals

-- Join Checks
SELECT s. product, 
	COUNT(s.product), 
	COUNT(p.product)
FROM sales_pipeline s
LEFT JOIN products p
	ON s.product = p.product
GROUP BY s.product; -- GTXPro fails to match, labelled 'GTX Pro' in products table

SELECT s. sales_agent, 
	COUNT(s.sales_agent) - COUNT(t.sales_agent) AS discrepancy
FROM sales_pipeline s
FULL JOIN sales_teams t
	ON s.sales_agent = t.sales_agent
GROUP BY s.sales_agent; -- Null shows a -5 discrepancy, all other agents from sales_pipeline table match

SELECT * 
FROM sales_teams t
LEFT JOIN sales_pipeline s
	ON t.sales_agent = s.sales_agent
WHERE s.sales_agent IS NULL; -- 5 agents from sales_team table with no opportunity_id records

SELECT s.deal_stage, COUNT(*)
FROM accounts a
FULL JOIN sales_pipeline s
ON a.account = s.account
WHERE s.account IS NULL
GROUP BY s.deal_stage; -- 1425 deals with no account attached; 1088 engaging, 337 prospecting

SELECT *
FROM sales_pipeline s
FULL JOIN accounts a
ON a.account = s.account
WHERE s.account IS NOT NULL
	AND a.account IS NULL; -- 0 rows, so all named accounts in sales_pipeline match accounts table