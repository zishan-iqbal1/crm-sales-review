-- 4) Which sectors and accounts contributed most? 
-- What share of won value came from the top five and ten accounts?

-- sector performance
WITH sector_data AS(
	SELECT a.sector, 
			COUNT(s.opportunity_id) AS opportunities, 
			COUNT(CASE WHEN s.deal_stage IN('Won', 'Lost') THEN 1 ELSE NULL END) AS closed_deals, 
			COUNT(CASE WHEN s.deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
			SUM(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END), 2) AS avg_won_value
	FROM cleaned_sales_pipeline s
	LEFT JOIN accounts a
			ON 	s.account = a.account
	WHERE a.sector IS NOT NULL
	GROUP BY a.sector
)

SELECT RANK () OVER (ORDER BY won_value DESC) AS sector_rank,
		*,
		ROUND((won_value / closed_deals), 2) AS won_value_per_closed_opp,
		ROUND((won_deals::NUMERIC / closed_deals) * 100, 2) AS pct_conversion_rate, 
		ROUND((won_value / SUM(won_value) OVER()) * 100, 2) AS pct_share_of_total_value_won
FROM sector_data
ORDER BY pct_share_of_total_value_won DESC;

-- accounts performance
WITH accounts_data AS(
	SELECT account, 
			COUNT(opportunity_id) AS opportunities, 
			COUNT(CASE WHEN deal_stage IN('Won', 'Lost') THEN 1 ELSE NULL END) AS closed_deals, 
			COUNT(CASE WHEN deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
			SUM(CASE WHEN deal_stage = 'Won' THEN close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN close_value ELSE NULL END), 2) AS avg_won_value
	FROM cleaned_sales_pipeline
	WHERE account IS NOT NULL
	GROUP BY account
)

SELECT *,
		ROUND((won_value / closed_deals), 2) AS won_value_per_closed_opp,
		ROUND((won_deals::NUMERIC / closed_deals) * 100, 2) AS pct_conversion_rate, 
		ROUND((won_value / SUM(won_value) OVER()) * 100, 2) AS pct_share_of_total_value_won
FROM accounts_data
ORDER BY pct_share_of_total_value_won DESC;

-- group concentration
WITH grouped_data AS(
	SELECT s.*, 
			a. sector, 
			a.subsidiary_of,
		CASE WHEN a.subsidiary_of IS NULL THEN s.account ELSE a.subsidiary_of END AS corporate_group
	FROM cleaned_sales_pipeline s
	LEFT JOIN accounts a
		ON s.account = a.account
	WHERE deal_stage IN('Won', 'Lost')
), 
grouped_performance AS(
	SELECT corporate_group, 
			COUNT(DISTINCT account) as accounts_count,
			COUNT(opportunity_id) AS closed_deals,
			COUNT(CASE WHEN deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
			SUM(CASE WHEN deal_stage = 'Won' THEN close_value ELSE NULL END) AS won_value
	FROM grouped_data
	GROUP BY corporate_group
), 
grouped_ranking AS(
	SELECT ROW_NUMBER() OVER (ORDER BY won_value DESC, won_deals DESC) AS ranking,
		*,
		SUM(won_value) OVER (ORDER BY won_value DESC, won_deals DESC) AS cum_value_won
	FROM grouped_performance 
)

SELECT *, 
		ROUND((cum_value_won / SUM(won_value) OVER ()) * 100, 2) AS cum_pct_share_of_total_value,
		ROUND((COUNT(corporate_group) OVER (ORDER BY ranking)::NUMERIC / COUNT(corporate_group) OVER ()) * 100, 2) 
			AS cum_pct_of_groups
FROM grouped_ranking
ORDER BY won_value DESC;