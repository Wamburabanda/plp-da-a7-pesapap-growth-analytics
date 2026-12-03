# PesaPap Growth Analytics

## Project Summary

This project analyses PesaPap user growth, transaction activity, customer behaviour, and an onboarding experiment. SQLite, SQL, pandas, and statistical testing are used to answer business questions and support growth recommendations.

## Tables

### users

Primary Key:
user_id

### transactions

Primary Key:
txn_id

Foreign Key:
user_id

### experiment

Primary Key:
user_id

Foreign Key:
user_id

## How to Run

1. Run generate_data.py
2. Open pesapap_analysis.ipynb
3. Run all notebook cells from top to bottom

## Headline Recommendation

The simplified onboarding flow should be considered for rollout if the observed conversion-rate improvement is statistically significant and operationally sustainable.
