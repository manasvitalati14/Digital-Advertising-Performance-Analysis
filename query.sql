CREATE DATABASE DigitalAdvertising;
USE DigitalAdvertising;

CREATE TABLE Campaigns (
    Campaign_ID VARCHAR(10),
    Platform VARCHAR(20),
    Industry VARCHAR(50),
    Impressions INT,
    Clicks INT,
    Leads INT,
    Cost DECIMAL(10,2),
    Revenue DECIMAL(10,2)
);

INSERT INTO Campaigns VALUES
('C001','Instagram','Fashion',50000,2500,120,10000,30000),
('C002','Facebook','Education',30000,1200,60,6000,12000),
('C003','Google','Real Estate',80000,3000,90,20000,45000),
('C004','Instagram','Electronics',45000,2200,110,9000,28000),
('C005','Facebook','Coaching',35000,1500,75,7000,15000),
('C006','Google','Insurance',60000,2500,100,15000,40000);

SELECT Platform,
       SUM(Revenue) AS Total_Revenue
FROM Campaigns
GROUP BY Platform;

SELECT Platform,
       SUM(Leads) AS Total_Leads
FROM Campaigns
GROUP BY Platform;

SELECT Campaign_ID,
       Platform,
       ROUND((Clicks*100.0)/Impressions,2) AS CTR
FROM Campaigns;

SELECT Campaign_ID,
       Platform,
       ROUND(((Revenue-Cost)*100.0)/Cost,2) AS ROI
FROM Campaigns;

SELECT Campaign_ID,
       Platform,
       ROUND(Cost/Leads,2) AS CPL
FROM Campaigns;

SELECT Platform,
       SUM(Revenue) AS Revenue
FROM Campaigns
GROUP BY Platform
ORDER BY Revenue DESC;

SELECT Campaign_ID,
       Platform,
       ROUND(((Revenue-Cost)*100.0)/Cost,2) AS ROI
FROM Campaigns
ORDER BY ROI DESC
LIMIT 1;

SELECT Campaign_ID,
       Platform,
       Revenue
FROM Campaigns
ORDER BY Revenue DESC
LIMIT 1;

SELECT Platform,
       SUM(Leads) AS Total_Leads,
       SUM(Cost) AS Total_Cost,
       SUM(Revenue) AS Total_Revenue
FROM Campaigns
GROUP BY Platform;

SELECT * FROM Campaigns;




