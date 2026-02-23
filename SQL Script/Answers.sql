--South Africa Criminal Database - 30 SQL Questions (Questions Only)

--1. Display all records from the CriminalCases table.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database;

--2. Count the total number of cases in the table.

SELECT COUNT(*) AS number_of_cases
FROM criminal_database.dbo.south_africa_criminal_database
;

--3. Count the number of cases in each province.

SELECT Province,
COUNT(*) AS number_of_cases_in_each_province
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY Province
;

--4. Retrieve all cases where the crime type is Fraud.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE CrimeType = 'Fraud'
;

--5. Count the number of cases for each crime type.

SELECT CrimeType,
COUNT(*) AS num_of_cases_for_each_crime_type
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY CrimeType
;

--6. Display all cases classified as High or Critical risk.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE RiskLevel = 'High' OR RiskLevel = 'Critical'
;

--7. Calculate the average Financial Score of all suspects.

SELECT
AVG(FinancialScore) AS avg_financial_score_of_all_suspects
FROM criminal_database.dbo.south_africa_criminal_database
;

--8. Find the highest Estimated Fraud Amount recorded.

SELECT MAX(EstimatedFraudAmount_ZAR) AS highest_estimated_fraud_amount_recorded
FROM criminal_database.dbo.south_africa_criminal_database
;

--9. Retrieve the top 10 cases with the highest Estimated Fraud Amount.

SELECT TOP 10 *
FROM criminal_database.dbo.south_africa_criminal_database
ORDER BY EstimatedFraudAmount_ZAR desc
;

--10. Display all cases where the suspect was arrested.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE Arrested = 1
;

--11. Count how many suspects were arrested versus not arrested.(NOT COMPLETE)

SELECT COUNT(Arrested) as arrested_suspects
FROM criminal_database.dbo.south_africa_criminal_database
WHERE Arrested = '1'
;

--12. Count the number of cases associated with each bank.
--13. Calculate the total Estimated Fraud Amount per province.
--14. Retrieve all suspects older than 50 years.
--15. Calculate the average age of suspects per province.
--16. Display all cases recorded from 2020 onwards.
--17. Count how many cases resulted in a Convicted status.
--18. Retrieve all suspects with more than three previous offenses.
--19. Show the distribution of cases by Risk Level.
--20. Calculate the total Estimated Fraud Amount across all cases.
--21. Identify the province with the highest number of cases.
--22. Retrieve the youngest suspect in the dataset.
--23. Retrieve the oldest suspect in the dataset.
--24. Count the number of cases handled by each investigating officer.