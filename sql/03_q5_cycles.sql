-- 5) Where did deals take the longest to close, comparing products and teams separately for wins and losses?

-- time to close by product
WITH closed_deals_product AS(
	SELECT *, 
			close_date - engage_date AS days_to_close
	FROM cleaned_sales_pipeline
	WHERE deal_stage IN('Won', 'Lost')
)

SELECT cleaned_product,
		COUNT(opportunity_id) AS closed_deals,
		ROUND(AVG(days_to_close), 2) AS avg_days_to_close,
		COUNT(CASE WHEN deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
		ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN days_to_close ELSE NULL END), 2) AS avg_days_to_win,
		COUNT(CASE WHEN deal_stage = 'Lost' THEN 1 ELSE NULL END) AS lost_deals,
		ROUND(AVG(CASE WHEN deal_stage = 'Lost' THEN days_to_close ELSE NULL END), 2) AS avg_days_to_loss,
		ROUND((AVG(CASE WHEN deal_stage = 'Won' THEN days_to_close ELSE NULL END) / 
			AVG(CASE WHEN deal_stage = 'Lost' THEN days_to_close ELSE NULL END) - 1) * 100, 2) AS pct_discrepancy
FROM closed_deals_product
GROUP BY cleaned_product
ORDER BY avg_days_to_close DESC;

-- time to close by team
WITH closed_deals_team AS(
	SELECT *, 
			close_date - engage_date AS days_to_close
	FROM cleaned_sales_pipeline p
	LEFT JOIN sales_teams t
		ON p.sales_agent = t.sales_agent
	WHERE deal_stage IN('Won', 'Lost')
)

SELECT manager AS team,
		COUNT(opportunity_id) AS closed_deals,
		ROUND(AVG(days_to_close), 2) AS avg_days_to_close,
		COUNT(CASE WHEN deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
		ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN days_to_close ELSE NULL END), 2) AS avg_days_to_win,
		COUNT(CASE WHEN deal_stage = 'Lost' THEN 1 ELSE NULL END) AS lost_deals,
		ROUND(AVG(CASE WHEN deal_stage = 'Lost' THEN days_to_close ELSE NULL END), 2) AS avg_days_to_loss, 
		ROUND((AVG(CASE WHEN deal_stage = 'Won' THEN days_to_close ELSE NULL END) / 
			AVG(CASE WHEN deal_stage = 'Lost' THEN days_to_close ELSE NULL END) - 1) * 100, 2) AS pct_discrepancy
FROM closed_deals_team
GROUP BY team
ORDER BY avg_days_to_close DESC;
		