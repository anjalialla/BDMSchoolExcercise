USE amy;

SELECT school, region, 
CONCAT('$',FORMAT(starting_median, 2)) AS starting_median, 
CONCAT('$',FORMAT(mid_career_median, 2)) AS mid_career_median,
CONCAT('$',FORMAT(mid_career_90, 2)) AS mid_career_90
FROM school_salary
WHERE school = "Rutgers University";

SELECT conference, count(school_name) AS "Number of Schools"
FROM school
GROUP BY conference
ORDER BY count(school_name) DESC, conference;

SELECT *
FROM school_salary
WHERE  school LIKE "%tech%"
ORDER BY starting_median DESC;

SELECT school, 
CONCAT('$',FORMAT(starting_median, 2)) AS starting_median, 
CONCAT('$',FORMAT(mid_career_median, 2)) AS mid_career_median,
CONCAT('$',FORMAT(mid_career_90, 2)) AS mid_career_90
FROM school_salary
WHERE school IN ("Fairleigh Dickinson University", "Princeton University", 
"Rider University", "Rutgers University", "Seton Hall University", "Stevens Institute of Technology")
ORDER BY school ASC;

SELECT conference, region
FROM school_salary JOIN school
ON school_salary.school = school.school_name
GROUP BY conference, region
ORDER BY conference, region;

SELECT school, conference, region, mid_career_median
FROM school_salary JOIN school
ON school_salary.school = school.school_name
WHERE region = "Northeastern" AND conference IS NOT NULL
ORDER BY mid_career_median DESC;

SELECT school, conference, region, starting_median, mid_career_median, mid_career_90
FROM school_salary LEFT JOIN school
ON school_salary.school = school.school_name
WHERE region = "Northeastern"
AND mid_career_median = (
	SELECT MAX(mid_career_median)
	FROM school_salary
	WHERE region = "Northeastern"
);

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
