-- 3) Which products and series drove won sales, and how did conversion and average deal values compare? 
-- How does close_value compare to sales_price? 

-- series performance
WITH series_performance AS(
	SELECT p.series, 
			COUNT(s.opportunity_id) AS opportunities,
			COUNT(CASE WHEN s.deal_stage IN('Won', 'Lost') THEN s.opportunity_id ELSE NULL END) AS deals_closed,
			COUNT(CASE WHEN s.deal_stage = 'Won' THEN 1 ELSE NULL END) AS deals_won,
			SUM(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END), 2) AS avg_won_value
	FROM cleaned_sales_pipeline s
	LEFT JOIN products p
		ON s.cleaned_product = p.product
	GROUP BY p.series
)

SELECT *, 
		ROUND((deals_won::NUMERIC / deals_closed) * 100, 2) AS pct_conversion_rate,
		ROUND((won_value / SUM(won_value) OVER ()) * 100, 2) AS pct_share_of_won_value,
		ROUND((deals_won / SUM(deals_won) OVER ()) * 100, 2) AS pct_share_of_deals_won
FROM series_performance
ORDER BY pct_share_of_won_value DESC;

-- product performance
WITH product_performance AS(
	SELECT p.product, 
			COUNT(s.opportunity_id) AS opportunities,
			COUNT(CASE WHEN s.deal_stage IN('Won', 'Lost') THEN s.opportunity_id ELSE NULL END) AS deals_closed,
			COUNT(CASE WHEN s.deal_stage = 'Won' THEN 1 ELSE NULL END) AS deals_won,
			SUM(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END) AS won_value,
			ROUND(AVG(CASE WHEN s.deal_stage = 'Won' THEN s.close_value ELSE NULL END), 2) AS avg_won_value, 
			p.sales_price
	FROM cleaned_sales_pipeline s
	LEFT JOIN products p
		ON s.cleaned_product = p.product
	GROUP BY p.product, p.sales_price
)

SELECT *, 
		ROUND(avg_won_value / sales_price, 4) AS won_value_sales_price_ratio,
		ROUND((deals_won::NUMERIC / deals_closed) * 100, 2) AS pct_conversion_rate,
		ROUND((won_value / SUM(won_value) OVER ()) * 100, 2) AS pct_share_of_won_value,
		ROUND((deals_won / SUM(deals_won) OVER ()) * 100, 2) AS pct_share_of_deals_won
FROM product_performance
ORDER BY pct_share_of_won_value DESC;