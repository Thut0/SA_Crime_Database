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

--11. Count how many suspects were arrested versus not arrested.

SELECT 
    SUM(CASE WHEN Arrested = 1 THEN 1 ELSE 0 END) AS arrested,
    SUM(CASE WHEN Arrested = 0 THEN 1 ELSE 0 END) AS not_arrested
FROM criminal_database.dbo.south_africa_criminal_database;

--12. Count the number of cases associated with each bank.

SELECT BankInvolved,
COUNT(*) AS num_of_cases_associated_with_each_bank
FROM criminal_database.dbo.south_africa_criminal_database
Group by BankInvolved
;

--13. Calculate the total Estimated Fraud Amount per province.

SELECT Province,
SUM(EstimatedFraudAmount_ZAR) AS estimated_fraud_amount_per_province
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY Province
;

--14. Retrieve all suspects older than 50 years.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE Age > 50
;

--15. Calculate the average age of suspects per province.

SELECT Province,
AVG(Age) AS average_age_of_suspects_per_province
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY Province
;

--16. Display all cases recorded from 2020 onwards.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE CrimeDate >= '2020'
;

--17. Count how many cases resulted in a Convicted status.

SELECT CaseStatus,
COUNT(RecordID) AS resulted_in_convicted_status
FROM criminal_database.dbo.south_africa_criminal_database
WHERE CaseStatus = 'Convicted'
GROUP BY CaseStatus
;

--18. Retrieve all suspects with more than three previous offenses.

SELECT *
FROM criminal_database.dbo.south_africa_criminal_database
WHERE PreviousOffenses > 3
;

--19. Show the distribution of cases by Risk Level.

SELECT RiskLevel,
Count(*) AS distribution_of_cases_by_risk_level
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY RiskLevel
;

--20. Calculate the total Estimated Fraud Amount across all cases.

SELECT SUM(CAST(EstimatedFraudAmount_ZAR AS BIGINT)) AS total_estimated_fraud_amount
FROM criminal_database.dbo.south_africa_criminal_database;

--21. Identify the province with the highest number of cases.

SELECT TOP 1 Province,
COUNT(*) AS num_of_cases
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY Province
ORDER BY num_of_cases desc
;

--22. Retrieve the youngest suspect in the dataset.

SELECT TOP 1 *
FROM criminal_database.dbo.south_africa_criminal_database
ORDER BY AGE asc
;

--23. Retrieve the oldest suspect in the dataset.

SELECT TOP 1 *
FROM criminal_database.dbo.south_africa_criminal_database
ORDER BY AGE desc
;

--24. Count the number of cases handled by each investigating officer.

SELECT InvestigatingOfficer,
COUNT(*) AS num_of_cases_handled_by_each_investigating_officer
FROM criminal_database.dbo.south_africa_criminal_database
GROUP BY InvestigatingOfficer
;