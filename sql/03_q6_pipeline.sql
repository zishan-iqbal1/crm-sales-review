-- 6) Open pipeline: How were open opportunities distributed by stage, team and product, 
-- and which were oldest at the cut-off?

-- opportunities by deal stage
SELECT deal_stage,
		COUNT(opportunity_id) AS opportunities, 
		ROUND((COUNT(opportunity_id) / SUM(COUNT(opportunity_id)) OVER ()) * 100, 2) AS pct_share
FROM cleaned_sales_pipeline
GROUP BY deal_stage
ORDER BY opportunities DESC;

-- open opportunities by product
WITH product_opps AS (
	SELECT cleaned_product, 
			COUNT(opportunity_id) AS total_opportunities,
			COUNT(CASE WHEN deal_stage IN('Engaging', 'Prospecting') THEN 1 ELSE NULL END) AS open_opportunities,
			COUNT(CASE WHEN deal_stage = 'Engaging' THEN 1 ELSE NULL END) AS engaging,
			COUNT(CASE WHEN deal_stage = 'Prospecting' THEN 1 ELSE NULL END) AS prospecting
	FROM cleaned_sales_pipeline
	GROUP BY cleaned_product
)

SELECT *, 
		ROUND((open_opportunities::NUMERIC / total_opportunities) * 100, 2) AS pct_open_over_total,
		ROUND((open_opportunities / SUM(open_opportunities) OVER()) * 100, 2) AS pct_open_across_products,
		ROUND((engaging / SUM(engaging) OVER()) * 100, 2) AS pct_engaging_across_products,
		ROUND((prospecting / SUM(prospecting) OVER()) * 100, 2) AS pct_prospecting_across_products
FROM product_opps
ORDER BY open_opportunities DESC;

-- open opportunities by team
WITH team_opps AS (
	SELECT t.manager, 
			COUNT(opportunity_id) AS total_opportunities,
			COUNT(CASE WHEN deal_stage IN('Engaging', 'Prospecting') THEN 1 ELSE NULL END) AS open_opportunities,
			COUNT(CASE WHEN deal_stage = 'Engaging' THEN 1 ELSE NULL END) AS engaging,
			COUNT(CASE WHEN deal_stage = 'Prospecting' THEN 1 ELSE NULL END) AS prospecting
	FROM cleaned_sales_pipeline p
	LEFT JOIN sales_teams t
		ON p.sales_agent = t.sales_agent
	GROUP BY t.manager
)

SELECT *, 
		ROUND((open_opportunities::NUMERIC / total_opportunities) * 100, 2) AS pct_open_over_total,
		ROUND((open_opportunities / SUM(open_opportunities) OVER()) * 100, 2) AS pct_open_across_teams,
		ROUND((engaging / SUM(engaging) OVER()) * 100, 2) AS pct_engaging_across_teams,
		ROUND((prospecting / SUM(prospecting) OVER()) * 100, 2) AS pct_prospecting_across_teams
FROM team_opps
ORDER BY open_opportunities DESC;

-- oldest open deals
SELECT p.*, 
		t.manager,
		'2017-12-31' - engage_date AS days_engaging
FROM cleaned_sales_pipeline p
LEFT JOIN sales_teams t
	ON p.sales_agent = t.sales_agent 
WHERE deal_stage = 'Engaging'
ORDER BY days_engaging DESC, opportunity_id