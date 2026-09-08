USE amy;

SET SQL_SAFE_UPDATES = 0;

SELECT *
FROM school_src;

UPDATE school_src
SET conference = "ACC"
WHERE school_name = "Stanford University";

UPDATE school_src
SET conference = "ACC"
WHERE school_name = "University of California, Berkeley";

UPDATE school_src
SET conference = "Big 12"
WHERE school_name = "Arizona State University (ASU)";

UPDATE school_src
SET conference = "Big 12"
WHERE school_name = "University of Arizona";

UPDATE school_src
SET conference = "Big 12"
WHERE school_name = "University of Colorado - Boulder (UCB)";

UPDATE school_src
SET conference = "Big 12"
WHERE school_name = "University of Utah";

UPDATE school_src
SET conference = "Big Ten"
WHERE school_name = "University of California at Los Angeles (UCLA)";

UPDATE school_src
SET conference = "Big Ten"
WHERE school_name = "University of Oregon";

UPDATE school_src
SET conference = "Big Ten"
WHERE school_name = "University of Washington (UW)";

SELECT *
FROM school_src;  

SELECT *
FROM school_salary_src;

UPDATE school_salary_src
SET starting_median = REPLACE(starting_median,",",""),
mid_career_median = REPLACE(mid_career_median,",",""),
mid_career_90 = REPLACE(mid_career_90,",","");

UPDATE school_salary_src
SET starting_median = REPLACE(starting_median,"$",""),
mid_career_median = REPLACE(mid_career_median,"$",""),
mid_career_90 = REPLACE(mid_career_90,"$","");

UPDATE school_salary_src
SET starting_median = NULL
WHERE starting_median = "";

UPDATE school_salary_src
SET mid_career_median = NULL
WHERE mid_career_median = "";

UPDATE school_salary_src
SET mid_career_90 = NULL
WHERE mid_career_90 = "";

SELECT *
FROM school_salary_src;

SELECT school_name
FROM school_src
WHERE school_name NOT IN (
    SELECT school
    FROM school_salary_src
);

/*
Rutgers --> Rutgers University
Notre Dame --> University of Notre Dame
University of Central Florida --> University of Central Florida (UCF)
University of Houston --> University of Houston (UH)
*/

UPDATE school_src
SET school_name = "Rutgers University"
WHERE school_name = "Rutgers";

UPDATE school_src
SET school_name = "University of Notre Dame"
WHERE school_name = "Notre Dame";

UPDATE school_src
SET school_name = "University of Central Florida (UCF)"
WHERE school_name = "University of Central Florida";

UPDATE school_src
SET school_name = "University of Houston (UH)"
WHERE school_name = "University of Houston";

SELECT *
FROM school_salary_src;

DROP TABLE IF EXISTS school;
DROP TABLE IF EXISTS school_salary;

CREATE TABLE school_salary (
   school VARCHAR(70) PRIMARY KEY,
   region VARCHAR(15)
   CHECK (region in ("Northeastern", "Southern", "Western", "Midwestern", "California")),
   starting_median DECIMAL(10,2),
   mid_career_median DECIMAL(10,2),
   mid_career_90 DECIMAL(10,2)
);

CREATE TABLE school (
   school_name VARCHAR(70) PRIMARY KEY,
   FOREIGN KEY (school_name) REFERENCES school_salary(school),
   conference VARCHAR(15) NOT NULL
   CHECK (conference in ("Patriot", "Pac-12", "SEC", "Big 12", "ACC", "Big Ten", "Independent"))
);
 
INSERT INTO school_salary (school, region, starting_median, mid_career_median,mid_career_90)
SELECT school, region, starting_median, mid_career_median,mid_career_90
FROM school_salary_src;

INSERT INTO school (school_name, conference)
SELECT school_name, conference
FROM school_src;

SELECT *
FROM school;

SELECT *
FROM school_salary;
