-- 2) Which regional offices and teams contributed most with respect to opportunity volume, win rate and deal size?

-- regional office performance
WITH regional_data AS(
	SELECT t.regional_office AS office,
			COUNT(s.opportunity_id) AS opportunities,
			COUNT(CASE WHEN s.deal_stage IN('Won', 'Lost') THEN 1 ELSE NULL END) AS closed_deals,
			COUNT(CASE WHEN s.deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
			SUM(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN s.close_value ELSE NULL END), 2) AS avg_deal_size
	FROM cleaned_sales_pipeline s
	LEFT JOIN sales_teams t
		ON s.sales_agent = t.sales_agent
	GROUP BY t.regional_office
)

SELECT *, 
		ROUND((won_deals::NUMERIC / closed_deals) * 100, 2) AS win_pct,
		ROUND((won_value / SUM(won_value) OVER ()) * 100, 2) pct_share_of_won_value,
		ROUND((won_deals / SUM(won_deals) OVER ()) * 100, 2) AS pct_share_of_won_deals,
		ROUND((opportunities / SUM(opportunities) OVER ()) *100, 2) AS pct_share_of_total_opps
FROM regional_data
ORDER BY pct_share_of_won_value DESC;

-- team performance
WITH team_data AS(
	SELECT t.manager AS manager,
			t.regional_office AS office,
			COUNT(DISTINCT t.sales_agent) AS agents,
			COUNT(s.opportunity_id) AS opportunities,
			COUNT(CASE WHEN s.deal_stage IN('Won', 'Lost') THEN 1 ELSE NULL END) AS closed_deals,
			COUNT(CASE WHEN s.deal_stage = 'Won' THEN 1 ELSE NULL END) AS won_deals,
			SUM(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END), 2) AS avg_deal_size
	FROM cleaned_sales_pipeline s
	LEFT JOIN sales_teams t
		ON s.sales_agent = t.sales_agent
	GROUP BY manager, office
)

SELECT *, 
		ROUND((won_deals::NUMERIC / closed_deals) * 100, 2) AS win_pct,
		ROUND((won_value / SUM(won_value) OVER ()) * 100, 2) pct_share_of_won_value,
		ROUND((won_deals / SUM(won_deals) OVER ()) * 100, 2) AS pct_share_of_total_wins,
		ROUND((opportunities / SUM(opportunities) OVER ()) *100, 2) AS pct_share_of_total_opps
FROM team_data
ORDER BY pct_share_of_won_value DESC;