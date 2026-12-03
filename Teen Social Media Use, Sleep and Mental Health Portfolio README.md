# Teen Social Media Use, Sleep and Mental Health

By Paul Macharia (Pamain). A MySQL and Power BI portfolio project.

## Overview

An end to end analysis of 1,200 teens aged 13 to 19, using MySQL for exploration and Power BI for visualization. The goal was to find out how social media use, sleep and lifestyle habits relate to stress, anxiety and depression.

## Tools

MySQL, Power BI, DAX

## Dataset

13 columns covering age, gender, daily social media hours, platform, sleep hours, screen time before sleep, academic performance, physical activity, social interaction level, stress, anxiety, addiction level and a depression label. There were no missing values.

## Process

1. Created a MySQL database and table, and loaded the CSV with `LOAD DATA LOCAL INFILE`
2. Verified the load: 1,200 rows, with 1,169 labelled not depressed and 31 labelled depressed
3. Wrote SQL queries for overall averages, group comparisons, a depression profile, and usage and sleep bands
4. Connected Power BI to the data, built calculated columns (usage bands, sleep bands) and DAX measures
5. Built a two page dashboard: Overview and Group Comparisons

## Key Findings

1. Only 31 of 1,200 teens (2.58%) are labelled depressed.
2. Depression appears only at high usage. The rate is 0% for teens using social media under 5 hours a day, 4.42% at 5 to 6 hours, and 6.55% at 6 to 8 hours.
3. Short sleep shows the same pattern. 8.33% of teens sleeping under 5 hours are depressed, against 0% of those sleeping 6.5 hours or more.
4. Depressed teens average stress of 8.48 and anxiety of 8.61, compared with 5.37 and 5.56 for the rest.
5. Gender, platform and social interaction level make almost no difference. Average stress stays between 5.29 and 5.55 across all groups.
6. All 21 teens with four warning signs together (6 or more social media hours, 5.5 or fewer hours of sleep, stress of 7 or more, anxiety of 7 or more) are labelled depressed.

## Limitations

- With only 31 depressed cases, group level rates rest on very few teens.
- The patterns are unusually clean, and most other variables are uncorrelated, which suggests the data is simulated rather than real.
- This analysis shows relationships, not causes.

## Next Steps

Build a classification model in Python to predict depression, handling the class imbalance with class weights or SMOTE and judging it on recall and precision, not accuracy.

## Before You Publish

1. Add your dashboard screenshots to the repository, one for each page.
2. Add the .pbix file and your SQL scripts (the table creation and the queries) in a folder.
3. Include a link to the dataset source if you know where you downloaded it from.
