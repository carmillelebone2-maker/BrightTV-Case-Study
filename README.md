# 📺 BrightTV Case Study:  Subscriber & Viewership Analysis

## 1. Project Overview

The BrightTV Case Study focuses on analysing subscriber demographics and television viewership behaviour to generate insights that can support subscriber growth, improve audience engagement and inform content planning.

The project combines subscriber profile data and viewership records to explore audience characteristics, viewing patterns, channel popularity and content consumption trends.

The analysis aims to identify factors influencing viewing activity and highlight opportunities to improve engagement, particularly during periods of low viewership.

## 2. Project Objectives

- Analyse the demographic composition of BrightTV subscribers.
- Identify subscriber and viewership trends.
- Examine viewing behaviour across different days, times and months.
- Identify the most popular channels based on viewing activity.
- Analyse viewing duration and consumption patterns.
- Identify low-consumption periods and recommend opportunities to improve engagement.
- Provide data-driven recommendations to support business decision-making.

## 3. Tools & Technologies

The following tools were used throughout the project:

- **Databricks SQL:** Data cleaning, transformation, joining, calculations and analysis.
- **Microsoft Excel:** Data exploration, PivotTables, calculations and initial visualisations.
- **Looker Studio (Google Data Studio):** Interactive dashboard development, KPI scorecards, charts and filters.
- **GitHub:** Project documentation, version control and portfolio presentation.

## 4. Data Preparation & Methodology

The project involved two primary datasets:

- **User Profiles:** Subscriber demographic and registration information.
- **Viewership:** Television viewing activity and consumption records.

The datasets were combined using a **FULL OUTER JOIN** to retain records from both sources, including subscribers without viewing activity and viewership records without matching subscriber profiles.

Data preparation included:

- Identifying and handling missing values.
- Standardising inconsistent categorical values.
- Creating demographic classifications for age groups and gender.
- Converting viewing duration into numerical hours.
- Converting timestamps to South African Standard Time (SAST).
- Creating time-of-day and viewing-duration categories.
- Extracting day, month and hour information for trend analysis.
- Preparing the final combined dataset for analysis and visualisation.

Where categorical information was missing or inconsistent, values were standardised to **Unknown** where appropriate. NULL values were retained where source information was unavailable or no matching record existed.

## 5. Key Areas of Analysis

### 5.1 Subscriber Demographics

- Gender distribution.
- Age group distribution.
- Race distribution.
- Subscriber distribution by province.

### 5.2 Viewership & Consumption Trends

- Viewing activity by channel.
- Total viewing hours by channel.
- Viewing activity by hour of day.
- Viewing patterns across weekdays and weekends.
- Daily and monthly viewing trends.
- Viewing duration categories.
- Viewing activity across different time periods.

### 5.3 Business Performance Metrics

- Total registered subscribers.
- Number of unique viewers.
- Total viewing records.
- Total viewing hours.
- Average viewing duration.

## 6. Dashboard & Visualisations

An interactive BrightTV dashboard was developed using **Looker Studio** to present the findings in an accessible and visually structured format.

The dashboard includes:

- KPI scorecards highlighting key business metrics.
- Subscriber demographic visualisations.
- Channel popularity comparisons.
- Daily, weekly and monthly viewing trends.
- Viewing duration and time-of-day analysis.
- Interactive filters for exploring different subscriber and viewing categories.

## 7. Business Insights & Recommendations

The analysis aims to help BrightTV:

- Better understand its subscriber base.
- Identify demographic groups with strong or limited engagement.
- Recognise popular channels and viewing preferences.
- Identify low-consumption days and periods.
- Support content scheduling and programming decisions.
- Develop targeted engagement strategies to encourage more consistent viewership.
- Identify opportunities to improve subscriber retention and growth.

## 8. Skills Demonstrated

Through this case study, I developed and applied skills in:

- SQL querying and data manipulation.
- Data cleaning and preprocessing.
- FULL OUTER JOIN and data integration.
- Aggregate functions and calculated fields.
- NULL handling and data standardisation.
- Data transformation and classification.
- Exploratory data analysis (EDA).
- KPI development and business metrics.
- Data visualisation and dashboard development.
- Translating analytical findings into business recommendations.

## 9. Conclusion

The BrightTV Case Study demonstrates how data analytics can be used to understand subscriber behaviour, evaluate viewing activity and identify opportunities for business improvement.

By combining subscriber and viewership data, the project provides a structured approach to analysing audience engagement and consumption trends.

The findings can support more informed decisions around content planning, audience engagement, subscriber retention and long-term growth.

---

**Project Type:** Data Science Case Study    
**Tools:** Databricks SQL | Microsoft Excel | Looker Studio | Loveable | PowerBI | Canva | GitHub
