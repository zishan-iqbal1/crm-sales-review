-- Data loaded from data/accounts.csv using pgAdmin after table creation
CREATE TABLE accounts(
	account TEXT,
	sector TEXT,
	year_established INTEGER,
	revenue NUMERIC,
	employees INTEGER,
	office_location TEXT,
	subsidiary_of TEXT
);

-- Data loaded from data/products.csv using pgAdmin after table creation
CREATE TABLE products(
	product TEXT,
	series TEXT,
	sales_price NUMERIC
);

-- Data loaded from data/sales_pipeline.csv using pgAdmin after table creation
CREATE TABLE sales_pipeline(
	opportunity_id TEXT,
	sales_agent TEXT,
	product TEXT,
	account TEXT, 
	deal_stage TEXT,
	engage_date DATE,
	close_date DATE,
	close_value NUMERIC
);

-- Data loaded from data/sales_teams.csv using pgAdmin after table creation
CREATE TABLE sales_teams(
	sales_agent TEXT,
	manager TEXT,
	regional_office TEXT
);
