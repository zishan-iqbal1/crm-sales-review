-- 1) What was the trend of monthly and quarterly won sales value, deal count and average won deal value over the year?

--monthly data
WITH monthly_performance AS(
	SELECT DATE_TRUNC('month', close_date) AS close_month,
			COUNT(deal_stage) AS won_deals,
			SUM(close_value) AS won_value,
			AVG(close_value) AS avg_close
	FROM cleaned_sales_pipeline
	WHERE deal_stage = 'Won'
	GROUP BY close_month
)

SELECT LEFT(close_month::TEXT, 7) AS cleaned_month, 
		won_deals,
		ROUND((won_deals::NUMERIC / LAG(won_deals, 1) 
			OVER (ORDER BY close_month) - 1) * 100, 2) AS won_deals_pct_change,
		won_value,
		ROUND((won_value / LAG(won_value, 1) 
			OVER (ORDER BY close_month) - 1) * 100, 2) AS won_value_pct_change,
		ROUND(avg_close, 2) AS avg_close_value,
		ROUND((avg_close / LAG(avg_close, 1)
			OVER (ORDER BY close_month) - 1) * 100, 2) AS avg_close_pct_change
FROM monthly_performance
ORDER BY close_month;

--quarterly data, note that Q1 only includes March
WITH quarterly_performance AS(
	SELECT EXTRACT('quarter' FROM close_date) AS close_quarter,
			EXTRACT('year' FROM close_date) AS close_year,
			COUNT(deal_stage) AS won_deals,
			SUM(close_value) AS won_value,
			AVG(close_value) AS avg_close
	FROM cleaned_sales_pipeline
	WHERE deal_stage = 'Won'
	GROUP BY close_year, close_quarter
)

SELECT 'Q' || close_quarter || ', ' || close_year AS cleaned_quarter, 
		won_deals,
		ROUND((won_deals::NUMERIC / LAG(won_deals, 1) 
			OVER (ORDER BY close_year, close_quarter) - 1) * 100, 2) AS won_deals_pct_change,
		won_value,
		ROUND((won_value / LAG(won_value, 1) 
			OVER (ORDER BY close_year, close_quarter) - 1) * 100, 2) AS won_value_pct_change,
		ROUND(avg_close, 2) AS avg_close_value,
		ROUND((avg_close / LAG(avg_close, 1)
			OVER (ORDER BY close_year, close_quarter) - 1) * 100, 2) AS avg_close_pct_change
FROM quarterly_performance
ORDER BY close_year, close_quarter;