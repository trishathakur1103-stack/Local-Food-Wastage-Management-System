-- QUERY 1: Total Providers
SELECT COUNT(*) AS Total_Providers
FROM providers;

-- QUERY 2: Total Receivers
SELECT COUNT(*) AS Total_Receivers
FROM receivers;

-- QUERY 3: Total Food Listings
SELECT COUNT(*) AS Total_Food_Listings
FROM food_listings;

-- QUERY 4: Total Claims
SELECT COUNT(*) AS Total_Claims
FROM claims;

-- QUERY 5: Total Food Quantity
SELECT SUM(Quantity) AS Total_Food_Quantity
FROM food_listings;

-- QUERY 6: Food Listings by Provider Type
SELECT Provider_Type,
COUNT(*) AS Total_Listings
FROM food_listings
GROUP BY Provider_Type
ORDER BY Total_Listings DESC;

-- QUERY 7: Claim Status Distribution
SELECT Status,
COUNT(*) AS Total_Claims
FROM claims
GROUP BY Status
ORDER BY Total_Claims DESC;

-- QUERY 8: Top 10 Receivers by Claims
SELECT Receiver_ID,
COUNT(*) AS Number_of_Claims
FROM claims
GROUP BY Receiver_ID
ORDER BY Number_of_Claims DESC
LIMIT 10;

-- QUERY 9: Top 10 Providers by Food Listings
SELECT Provider_ID,
COUNT(*) AS Total_Listings
FROM food_listings
GROUP BY Provider_ID
ORDER BY Total_Listings DESC
LIMIT 10;

-- QUERY 10: Food Type Distribution
SELECT Food_Type,
COUNT(*) AS Total_Items
FROM food_listings
GROUP BY Food_Type
ORDER BY Total_Items DESC;

-- QUERY 11: Meal Type Distribution
SELECT Meal_Type,
COUNT(*) AS Total_Items
FROM food_listings
GROUP BY Meal_Type
ORDER BY Total_Items DESC;

-- QUERY 12: Total Quantity by Food Type
SELECT Food_Type,
SUM(Quantity) AS Total_Quantity
FROM food_listings
GROUP BY Food_Type
ORDER BY Total_Quantity DESC;

-- QUERY 13: Total Quantity by Meal Type
SELECT Meal_Type,
SUM(Quantity) AS Total_Quantity
FROM food_listings
GROUP BY Meal_Type
ORDER BY Total_Quantity DESC;

-- QUERY 14: Top 10 Cities by Food Listings
SELECT Location,
COUNT(*) AS Total_Listings
FROM food_listings
GROUP BY Location
ORDER BY Total_Listings DESC
LIMIT 10;

-- QUERY 15: Average Quantity per Food Listing
SELECT AVG(Quantity) AS Average_Quantity
FROM food_listings;

-- QUERY 16: Maximum Food Quantity Listed
SELECT MAX(Quantity) AS Maximum_Quantity
FROM food_listings;

-- QUERY 17: Minimum Food Quantity Listed
SELECT MIN(Quantity) AS Minimum_Quantity
FROM food_listings;

-- QUERY 18: Number of Providers in Each City
SELECT City,
COUNT(*) AS Total_Providers
FROM providers
GROUP BY City
ORDER BY Total_Providers DESC;

-- QUERY 19: Number of Receivers in Each City
SELECT City,
COUNT(*) AS Total_Receivers
FROM receivers
GROUP BY City
ORDER BY Total_Receivers DESC;

-- QUERY 20: Top 10 Food Items
SELECT Food_Name,
COUNT(*) AS Total_Listings
FROM food_listings
GROUP BY Food_Name
ORDER BY Total_Listings DESC
LIMIT 10;