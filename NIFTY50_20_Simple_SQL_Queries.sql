-- NIFTY 50: 20 SIMPLE SQLITE QUERIES
-- Tables: companies and nifty50_historical_prices
-- Run these statements after importing both supplied files.

-- Q1: Display all historical stock records.
SELECT * FROM nifty50_historical_prices;

-- Q2: Display the first 10 stock records.
SELECT * FROM nifty50_historical_prices LIMIT 10;

-- Q3: Display all company names.
SELECT company_name FROM companies;

-- Q4: Display all unique stock symbols.
SELECT DISTINCT Symbol FROM nifty50_historical_prices;

-- Q5: Find all records for ADANIENT.
SELECT * FROM nifty50_historical_prices WHERE Symbol = 'ADANIENT';

-- Q6: Find all records for RELIANCE.
SELECT * FROM nifty50_historical_prices WHERE Symbol = 'RELIANCE';

-- Q7: Use AND and OR to filter stock records.
SELECT Date, Symbol, Close, Volume
FROM nifty50_historical_prices
WHERE (Symbol = 'ADANIENT' AND Volume > 1000000)
   OR (Symbol = 'RELIANCE' AND Volume > 5000000);

-- Q8: Find selected stocks using IN.
SELECT Date, Symbol, Close FROM nifty50_historical_prices
WHERE Symbol IN ('TCS', 'INFY', 'HDFCBANK');

-- Q9: Find records within a date range using BETWEEN.
SELECT Date, Symbol, Close FROM nifty50_historical_prices
WHERE Date BETWEEN '2025-01-01' AND '2025-12-31';

-- Q10: Find symbols beginning with HDFC using LIKE.
SELECT DISTINCT Symbol FROM nifty50_historical_prices
WHERE Symbol LIKE 'HDFC%';

-- Q11: Exclude records with missing closing prices.
SELECT Date, Symbol, Close FROM nifty50_historical_prices
WHERE Close IS NOT NULL;

-- Q12: Show the 10 highest closing prices.
SELECT Date, Symbol, Close FROM nifty50_historical_prices
WHERE Close IS NOT NULL ORDER BY Close DESC LIMIT 10;

-- Q13: Show the 10 lowest available closing prices.
SELECT Date, Symbol, Close FROM nifty50_historical_prices
WHERE Close IS NOT NULL ORDER BY Close ASC LIMIT 10;

-- Q14: Count the total number of stock records.
SELECT COUNT(*) AS total_records FROM nifty50_historical_prices;

-- Q15: Count the total number of companies.
SELECT COUNT(*) AS total_companies FROM companies;

-- Q16: Calculate the average closing price for each company.
SELECT Symbol, AVG(Close) AS average_close
FROM nifty50_historical_prices WHERE Close IS NOT NULL
GROUP BY Symbol;

-- Q17: Calculate maximum, minimum closing price and total volume by company.
SELECT Symbol, MAX(Close) AS highest_close, MIN(Close) AS lowest_close,
       SUM(Volume) AS total_volume
FROM nifty50_historical_prices GROUP BY Symbol;

-- Q18: Show companies with total trading volume above one billion shares.
SELECT Symbol, SUM(Volume) AS total_volume
FROM nifty50_historical_prices GROUP BY Symbol
HAVING SUM(Volume) > 1000000000;

-- Q19: Combine company names with matching stock-price records (INNER JOIN).
SELECT c.company_name, p.Symbol, p.Date, p.Close
FROM companies AS c
INNER JOIN nifty50_historical_prices AS p ON c.symbol = p.Symbol
LIMIT 20;

-- Q20: Show every company and its latest available date (LEFT JOIN).
SELECT c.company_name, c.symbol, MAX(p.Date) AS latest_date
FROM companies AS c
LEFT JOIN nifty50_historical_prices AS p ON c.symbol = p.Symbol
GROUP BY c.company_name, c.symbol ORDER BY c.company_name;
