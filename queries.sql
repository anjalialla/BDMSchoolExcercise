USE amy;

/*
What is all the salary information about Rutgers University?  Use FORMAT and CONCAT 
to create a string for the salary that has a starting $ and a comma after the thousands 
place, for example:  $49,200.00 .  The salary columns in the result should be named 
starting_median, mid_career_median, and mid_career_90.
*/

SELECT school, region, 
CONCAT('$',FORMAT(starting_median, 2)) AS starting_median, 
CONCAT('$',FORMAT(mid_career_median, 2)) AS mid_career_median,
CONCAT('$',FORMAT(mid_career_90, 2)) AS mid_career_90
FROM school_salary
WHERE school = "Rutgers University";

/* 
How many schools are in each conference?  Name the column with the number of schools: 
"Number of Schools".  List the results in descending order of number of schools.  
If two conferences have the same number of schools, list the conferences in ascending order.
*/

SELECT conference, count(school_name) AS "Number of Schools"
FROM school
GROUP BY conference
ORDER BY count(school_name) DESC, conference;

/* 
What is all the information in the school_salary relation about tech schools in descending 
order by starting median salary?  
*/

SELECT *
FROM school_salary
WHERE  school LIKE "%tech%"
ORDER BY starting_median DESC;

/* 
List the school and salary information for these NJ schools:  
Fairleigh Dickinson University, Princeton University, Rider University,
Rutgers University, Seton Hall University, Stevens Institute of Technology 
in ascending order by school.  Use FORMAT and CONCAT to create a string for 
the salary that has a starting $ and a comma after the thousands place, for 
example:  $49,200.00 .  The salary columns in the result should be named 
starting_median, mid_career_median, and mid_career_90.
*/

SELECT school, 
CONCAT('$',FORMAT(starting_median, 2)) AS starting_median, 
CONCAT('$',FORMAT(mid_career_median, 2)) AS mid_career_median,
CONCAT('$',FORMAT(mid_career_90, 2)) AS mid_career_90
FROM school_salary
WHERE school IN ("Fairleigh Dickinson University", "Princeton University", 
"Rider University", "Rutgers University", "Seton Hall University", "Stevens Institute of Technology")
ORDER BY school ASC;
;

/* 
6.	What are the regions for the schools in each conference?  List the conference and 
region ordered by conference and then region.  For each conference, list each region once.
*/

SELECT conference, region
FROM school_salary JOIN school
ON school_salary.school = school.school_name
GROUP BY conference, region
ORDER BY conference, region;

/* 
What is the school, conference, region and mid_career_median for all the schools 
that have an athletic conference in the Northeastern Region in decreasing order 
of mid-career median salary?
*/

SELECT school, conference, region, mid_career_median
FROM school_salary JOIN school
ON school_salary.school = school.school_name
WHERE region = "Northeastern" AND conference IS NOT NULL
ORDER BY mid_career_median DESC;

/*What is the school, conference, region and all the salary information for schools 
in the Northeastern region with the highest mid_career_median salary?   Be sure to 
list qualifying schools even if they do not have an athletic conference listed.  You 
cannot use LIMIT to answer this question.  LIMIT 1 will not work if there is a tie 
for the highest salary.
*/

SELECT school, conference, region, starting_median, mid_career_median, mid_career_90
FROM school_salary LEFT JOIN school
ON school_salary.school = school.school_name
WHERE region = "Northeastern"
AND mid_career_median = (
	SELECT MAX(mid_career_median)
	FROM school_salary
	WHERE region = "Northeastern"
);

/* Excluding the Big Ten, what conference has the most member schools and how many member 
schools does it have?  The answer to this question would be the conference or conferences 
that have the second most schools of any conferences.  You cannot use LIMIT to answer 
this question.  LIMIT 1 will not work if there is a tie for the highest number of members.
*/
  
SELECT Conference, count(school_name) AS Member_Count
FROM school
WHERE conference != "Big Ten"
GROUP BY conference
HAVING Member_Count = (
	SELECT MAX(school.Member_Count)
	FROM (
		SELECT conference, count(school_name) AS "Member_Count"
		FROM school
		WHERE conference != "Big Ten"
		GROUP BY conference
	) 
	school
    );
