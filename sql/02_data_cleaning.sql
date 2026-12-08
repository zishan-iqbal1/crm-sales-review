-- While performing checks, I noticed a formatting inconsistency between the products and sales_pipeline tables
-- 'GTX Pro' in the products table and 'GTXPro' in the sales_pipeline table

-- Created a view to fix the inconsistency and prevent join issues
CREATE VIEW cleaned_sales_pipeline AS
	SELECT *, 
		(CASE WHEN product = 'GTXPro' THEN 'GTX Pro'
		ELSE product END) AS cleaned_product
	FROM sales_pipeline;

-- Check confirms GTX Pro matches correctly between products and cleaned_sales_pipeline
SELECT *
FROM cleaned_sales_pipeline s
JOIN products p
	ON s.cleaned_product = p.product
WHERE s.product = 'GTXPro';