# Healthcare Claims Analysis

<img src="https://github.com/1adityakadam/Healthcare-Claims-Analysis/blob/main/dashboards/Dashboard-Images/Page%201%20-%20Claims%20Overview.png"></img>
<img src="https://github.com/1adityakadam/Healthcare-Claims-Analysis/blob/main/dashboards/Dashboard-Images/Page%202%20-%20%20Provider%20Analysis.png"></src>
<img src="https://github.com/1adityakadam/Healthcare-Claims-Analysis/blob/main/dashboards/Dashboard-Images/Page%203%20-%20Demographic%20Insights.png"></src>
<img src="https://github.com/1adityakadam/Healthcare-Claims-Analysis/blob/main/dashboards/Dashboard-Images/Page%204%20-%20%20Trends%20Over%20Time.png"></src>

## Project Description

A healthcare claims management company wants to understand where its reimbursement money goes and which areas deserve closer review. This project analyzes 135,392 inpatient and outpatient claims from late 2008 through 2009, along with 63,968 beneficiaries and 1,353 healthcare providers.

The raw files were loaded into MySQL with a Python notebook and analyzed with SQL. They were then cleaned in Power Query and presented in a four page Power BI dashboard covering claims, providers, demographics and trends over time. The figures below are calculated from the raw data, so they can differ very slightly from the cleaned data used in the dashboard.

## Tech Used

- Python with pandas in a Jupyter notebook for loading the data
- MySQL for SQL analysis
- Power Query for data cleaning
- Power BI for the interactive dashboard
- Canva for the project report

## Impact

The analysis shows that claim costs are highly concentrated. A small share of claims, providers and patients accounts for most of the money, which gives the company a clear order in which to act.

- **Total reimbursement is $132.86 million across 135,392 claims.** This sets the scale for everything below. Even a one percent improvement would be worth about $1.3 million, so targeted reviews can pay for themselves quickly.

- **Inpatient claims are 7.1 percent of claim volume but 72.6 percent of reimbursement.** The average inpatient claim is $10,105 and the average outpatient claim is $289, about 35 times less. Review effort should follow the money, because checking one inpatient claim can matter as much as checking dozens of outpatient claims.

- **The top 10 percent of providers receive 64.4 percent of reimbursement.** Those 136 providers shape most of the company's cost, and the largest, PRV53866, alone received $6.10 million. Working with a focused group is far more practical than trying to monitor all 1,353 providers equally.

- **In 2009, 2,823 inpatient claims above $10,000 totaled $58.56 million.** These claims came from 421 providers and made up 62.3 percent of inpatient reimbursement for that year, with the largest at $125,000. A review rule at this threshold would cover most of the inpatient money while looking at less than a third of the claims.

- **Beneficiaries with five or more chronic conditions are 43.2 percent of people but 63.2 percent of reimbursement.** They cost an average of $3,039 compared with $1,346 for everyone else. Costs rise steadily with each added condition, which makes this group the natural focus for care management.

- **Ischemic heart disease affects 71.7 percent of beneficiaries, diabetes 65.3 percent and heart failure 54.3 percent.** These conditions are common across the whole population, so programs built around them would reach most members. That gives them a wider return than programs aimed at rarer conditions.

- **Inpatient stays over 14 days average $19,701, compared with $7,541 for stays of up to 3 days.** Cost climbs steadily with length of stay, and the average stay is 5.8 days. Long stays are only 7.1 percent of inpatient claims, so they can be reviewed case by case without much extra workload.

- **Inpatient claims with more than one physician average $12,337, compared with $6,575 for the rest.** They make up 61.3 percent of inpatient claims and cost nearly twice as much. Some of this reflects more complex care, so the data alone cannot show whether all of the extra cost is justified.

- **12.1 percent of inpatient beneficiaries have two or more inpatient claims.** That is 1,007 of 8,351 people. Repeat hospital stays are expensive and can sometimes be avoided with better follow up, so this group offers both cost savings and better patient outcomes.

- **Monthly reimbursement stays between about $10 million and $12 million for most of 2009, then falls to $7.93 million in December.** The steady pattern makes budgeting easier because there is no large seasonal spike. The December drop may reflect claims that were not yet filed, so it should be checked before anyone treats it as a real saving.

## Recommendations

1. **Add a review step for inpatient claims above $10,000.** Prioritize these claims for coding and medical necessity checks. About 30 percent of inpatient claims hold over 62 percent of the money, so this is the most efficient place to start.

2. **Benchmark the top 136 providers.** Compare their average cost per claim and length of stay against similar providers, then talk to those that stand out. A high total may simply reflect a large hospital, so comparing like with like avoids unfair conclusions.

3. **Launch care management for members with five or more chronic conditions.** Offer care coordination, medication support and regular check ins. This group drives most of the cost, and better managed conditions can reduce avoidable hospital stays.

4. **Build programs around heart disease and diabetes.** Use prevention and early intervention for these two conditions first. They affect most beneficiaries, so even a small improvement would reach a large number of people.

5. **Review long inpatient stays while they are happening.** Flag stays as they approach 14 days and work with hospitals on discharge planning. Acting during the stay can prevent cost, while reviewing it afterward can only explain it.

6. **Follow up with members after discharge.** Contact them soon after they leave the hospital, and start with the 1,007 people who already have repeat stays. This is a low cost way to reduce both readmissions and reimbursement.

7. **Audit a sample of multi physician claims.** Check whether the extra physicians match the complexity of the case. The cost gap is large, and a sample audit can show whether wider review is worthwhile before more money is spent on it.

8. **Check for late claims before closing each year.** Compare December claims with later filings to see how much is still outstanding. This keeps year end budgets from understating true cost.
