LOAD DATA
INFILE 'C:\Users\pk962\OneDrive\Documents\COVID19Analysis\data\covid_19_clean_complete.csv'
TRUNCATE
INTO TABLE covid19
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    Province,
    Country,
    Lat,
    Long_val,
    Report_Date DATE "YYYY-MM-DD",
    Confirmed,
    Deaths,
    Recovered,
    Active,
    WHO_Region
)