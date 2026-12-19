# Bright TV Viewership Analysis

## Project Overview

Bright TV is a television service with viewers across South Africa. This project analyses viewership records and user profiles to understand who watches Bright TV, what channels they watch, where they are located, and when they watch.

The project covers 10,000 viewership records from 1 January 2016 to 31 March 2016, covering the first quarter of 2016. After cleaning and joining the datasets, the final analysis dataset contains 8,943 valid viewership records.

## Business Problem

Bright TV needs to understand its audience in order to improve programming, marketing, and viewer retention. Management needs to know which provinces and demographic groups watch the most, which channels are most popular, and whether viewers watch more on weekdays or weekends.

Without this analysis, decisions about content, advertising, and promotions would be based on assumptions instead of viewer data.

## Project Aim

The aim of this project is to:

- Measure total viewership and viewing duration
- Identify the provinces with the highest and lowest viewership
- Analyse viewership by age group, gender, and race
- Identify the most watched channels
- Compare weekday and weekend viewing behaviour
- Provide recommendations to grow and retain the audience

## Analysis Focus

The analysis focuses on:

- *Viewership performance:* Total viewership sessions and total viewing duration in minutes
- *Geographic analysis:* Viewership by province, including Gauteng, Western Cape, KwaZulu-Natal, and Northern Cape
- *Demographic analysis:* Viewership by age group, gender, and race
- *Channel performance:* Most watched channels and viewing duration per channel
- *Viewing patterns:* Weekday versus weekend viewership and viewing by day of the week
- *Data quality:* Removing invalid records where age was 0 or province, race, and gender were recorded as "None"

## Data Used

The project uses two main datasets:

- *Viewership:* User ID, channel, record date and time, and viewing duration
- *User Profiles:* User ID, name, surname, email, gender, race, age, province, and social media handle

The datasets were joined using UserID to create one enriched dataset for analysis.

## Tools Used

- *Databricks:* Data storage, exploration, cleaning, and preparation
- *SQL:* Joining tables, filtering invalid records, aggregations, and CASE statements to create categories such as age group and weekday/weekend
- *Microsoft Excel:* PivotTables, PivotCharts, slicers, and dashboard reporting
- *Gamma:* Creating the final presentation
- *GitHub:* Project documentation and portfolio presentation
