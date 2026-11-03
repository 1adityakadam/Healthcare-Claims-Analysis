/*
Healthcare Claims Analysis
Run the loading notebook first, then run these queries in MySQL.
The tables are beneficiaries, inpatient_claims, outpatient_claims and providers.
Source column names such as InscClaimAmtReimbursed are kept so they match the original data files.
*/

USE healthcare_claims;


/* Question 1: Total inpatient reimbursement by provider. */

SELECT
    Provider AS provider_id,
    SUM(InscClaimAmtReimbursed) AS total_reimbursed
FROM inpatient_claims
GROUP BY Provider
ORDER BY total_reimbursed DESC;


/* Question 2: Top 5 providers by number of outpatient claims. */

SELECT
    Provider AS provider_id,
    COUNT(*) AS total_claims
FROM outpatient_claims
GROUP BY Provider
ORDER BY total_claims DESC
LIMIT 5;


/* Question 3: Beneficiaries with diabetes. In the source data, 1 means yes and 2 means no. */

SELECT COUNT(*) AS beneficiaries_with_diabetes
FROM beneficiaries
WHERE ChronicCond_Diabetes = 1;


/* Question 4: Average inpatient reimbursement by gender. In the source data, 1 means male and 2 means female. */

SELECT
    CASE WHEN person.Gender = 1 THEN 'Male' ELSE 'Female' END AS gender,
    ROUND(AVG(claim.InscClaimAmtReimbursed), 2) AS average_reimbursed
FROM inpatient_claims AS claim
JOIN beneficiaries AS person
    ON person.BeneID = claim.BeneID
GROUP BY person.Gender;


/* Question 5: Full claim history for one beneficiary. */

SELECT 'Inpatient' AS claim_type, BeneID, ClaimID, ClaimStartDt, ClaimEndDt, Provider, InscClaimAmtReimbursed
FROM inpatient_claims
WHERE BeneID = 'BENE21203'
UNION ALL
SELECT 'Outpatient' AS claim_type, BeneID, ClaimID, ClaimStartDt, ClaimEndDt, Provider, InscClaimAmtReimbursed
FROM outpatient_claims
WHERE BeneID = 'BENE21203'
ORDER BY ClaimStartDt;


/* Question 6: Inpatient claims above $10,000 with an admission date in 2009. */

SELECT
    COUNT(*)                    AS high_value_claims,
    COUNT(DISTINCT Provider)    AS providers_involved,
    SUM(InscClaimAmtReimbursed) AS total_reimbursed,
    MAX(InscClaimAmtReimbursed) AS largest_claim
FROM inpatient_claims
WHERE YEAR(AdmissionDt) = 2009
  AND InscClaimAmtReimbursed > 10000;


/* Question 7: Average inpatient annual deductible for beneficiaries aged 65 and over.
   Age is measured at the end of 2009, the year of the claims, so the answer does not change with today's date. */

SELECT
    ROUND(AVG(person.IPAnnualDeductibleAmt), 2) AS average_annual_deductible
FROM inpatient_claims AS claim
JOIN beneficiaries AS person
    ON person.BeneID = claim.BeneID
WHERE TIMESTAMPDIFF(YEAR, person.DOB, '2009-12-31') >= 65;


/* Question 8: Inpatient claims with more than one physician, compared with claims that have one or none. */

WITH claim_physicians AS (
    SELECT
        InscClaimAmtReimbursed,
        CASE WHEN AttendingPhysician IS NOT NULL THEN 1 ELSE 0 END
      + CASE WHEN OperatingPhysician IS NOT NULL THEN 1 ELSE 0 END
      + CASE WHEN OtherPhysician IS NOT NULL THEN 1 ELSE 0 END AS physician_count
    FROM inpatient_claims
)
SELECT
    CASE WHEN physician_count >= 2 THEN 'More than one' ELSE 'One or none' END AS physicians_on_claim,
    COUNT(*) AS total_claims,
    ROUND(AVG(InscClaimAmtReimbursed), 0) AS average_reimbursed
FROM claim_physicians
GROUP BY CASE WHEN physician_count >= 2 THEN 'More than one' ELSE 'One or none' END;


/* KPI 1: Claim volume and reimbursement by claim type. */

SELECT
    'Inpatient' AS claim_type,
    COUNT(*) AS total_claims,
    SUM(InscClaimAmtReimbursed) AS total_reimbursed,
    ROUND(AVG(InscClaimAmtReimbursed), 0) AS average_reimbursed
FROM inpatient_claims
UNION ALL
SELECT
    'Outpatient' AS claim_type,
    COUNT(*) AS total_claims,
    SUM(InscClaimAmtReimbursed) AS total_reimbursed,
    ROUND(AVG(InscClaimAmtReimbursed), 0) AS average_reimbursed
FROM outpatient_claims;


/* KPI 2: Share of total reimbursement held by the top 10 percent of providers. */

WITH all_claims AS (
    SELECT Provider, InscClaimAmtReimbursed FROM inpatient_claims
    UNION ALL
    SELECT Provider, InscClaimAmtReimbursed FROM outpatient_claims
),
provider_totals AS (
    SELECT
        Provider,
        SUM(InscClaimAmtReimbursed) AS total_reimbursed,
        NTILE(10) OVER (ORDER BY SUM(InscClaimAmtReimbursed) DESC) AS provider_decile
    FROM all_claims
    GROUP BY Provider
)
SELECT
    COUNT(*) AS top_decile_providers,
    SUM(total_reimbursed) AS top_decile_reimbursed,
    ROUND(SUM(total_reimbursed) * 100 / (SELECT SUM(total_reimbursed) FROM provider_totals), 1) AS share_of_total_percent
FROM provider_totals
WHERE provider_decile = 1;


/* KPI 3: Reimbursement per beneficiary by number of chronic conditions. */

WITH all_claims AS (
    SELECT BeneID, InscClaimAmtReimbursed FROM inpatient_claims
    UNION ALL
    SELECT BeneID, InscClaimAmtReimbursed FROM outpatient_claims
),
beneficiary_spend AS (
    SELECT BeneID, SUM(InscClaimAmtReimbursed) AS total_reimbursed
    FROM all_claims
    GROUP BY BeneID
),
beneficiary_conditions AS (
    SELECT
        person.BeneID,
        CASE WHEN ChronicCond_Alzheimer = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_Heartfailure = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_KidneyDisease = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_Cancer = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_ObstrPulmonary = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_Depression = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_Diabetes = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_IschemicHeart = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_Osteoporasis = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_rheumatoidarthritis = 1 THEN 1 ELSE 0 END
      + CASE WHEN ChronicCond_stroke = 1 THEN 1 ELSE 0 END AS condition_count,
        COALESCE(spend.total_reimbursed, 0) AS total_reimbursed
    FROM beneficiaries AS person
    LEFT JOIN beneficiary_spend AS spend
        ON spend.BeneID = person.BeneID
)
SELECT
    CASE WHEN condition_count >= 5 THEN '5 or more' ELSE 'Fewer than 5' END AS condition_group,
    COUNT(*) AS total_beneficiaries,
    SUM(total_reimbursed) AS total_reimbursed,
    ROUND(AVG(total_reimbursed), 0) AS average_reimbursed
FROM beneficiary_conditions
GROUP BY CASE WHEN condition_count >= 5 THEN '5 or more' ELSE 'Fewer than 5' END;


/* KPI 4: Average reimbursement by length of inpatient stay. */

WITH inpatient_stays AS (
    SELECT
        InscClaimAmtReimbursed,
        DATEDIFF(DischargeDt, AdmissionDt) AS stay_days
    FROM inpatient_claims
)
SELECT
    CASE
        WHEN stay_days <= 3 THEN '1. Up to 3 days'
        WHEN stay_days <= 7 THEN '2. 4 to 7 days'
        WHEN stay_days <= 14 THEN '3. 8 to 14 days'
        ELSE '4. Over 14 days'
    END AS stay_group,
    COUNT(*) AS total_claims,
    ROUND(AVG(InscClaimAmtReimbursed), 0) AS average_reimbursed
FROM inpatient_stays
GROUP BY stay_group
ORDER BY stay_group;


/* KPI 5: Beneficiaries with two or more inpatient claims. */

WITH inpatient_counts AS (
    SELECT BeneID, COUNT(*) AS inpatient_claim_count
    FROM inpatient_claims
    GROUP BY BeneID
)
SELECT
    COUNT(*) AS beneficiaries_with_inpatient_claims,
    SUM(CASE WHEN inpatient_claim_count >= 2 THEN 1 ELSE 0 END) AS repeat_beneficiaries,
    ROUND(SUM(CASE WHEN inpatient_claim_count >= 2 THEN 1 ELSE 0 END) * 100 / COUNT(*), 1) AS repeat_percent
FROM inpatient_counts;
