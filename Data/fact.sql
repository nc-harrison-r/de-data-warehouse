\c ncstaffsql
DROP TABLE IF EXISTS fact_nc_staff;
DROP TABLE IF EXISTS dim_manager;
DROP TABLE IF EXISTS dim_course;
DROP TABLE IF EXISTS dim_area;
DROP TABLE IF EXISTS dim_cohort_dates;
DROP TABLE IF EXISTS dim_staff_data;

-- Fact table = things you measure
-- Dimension table = things you can describe

CREATE TABLE dim_staff_data(
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100)
);

CREATE TABLE dim_cohort_dates(
    next_cohort_date_id SERIAL PRIMARY KEY,
    next_cohort_date TEXT
);

CREATE TABLE dim_area(
    area_id SERIAL PRIMARY KEY,
    area VARCHAR(50)
);

CREATE TABLE dim_course(
    course_id SERIAL PRIMARY KEY,
    course VARCHAR(100)
);

CREATE TABLE dim_manager(
    manager_id SERIAL PRIMARY KEY,
    manager VARCHAR(50)
);



INSERT INTO dim_staff_data(
    staff_id,
    first_name,
    last_name
    )
    SELECT DISTINCT staff_id, first_name, last_name FROM staff;
    
INSERT INTO dim_cohort_dates(
    next_cohort_date
    )
    SELECT DISTINCT next_cohort_date FROM staff;
    

INSERT INTO dim_area(
    area
    )
    SELECT DISTINCT area FROM staff;
    

INSERT INTO dim_course(
    course
    )
    SELECT DISTINCT course FROM staff;
    
INSERT INTO dim_manager(
    manager
    )
    SELECT DISTINCT manager FROM staff;
    

CREATE TABLE fact_nc_staff (
    fact_id SERIAL PRIMARY KEY,
    mentees INT, 
    mentees_staff_rating INT,
    daily_rate FLOAT,
    revenue FLOAT,
    staff_id INT REFERENCES dim_staff_data(staff_id),
    next_cohort_date_id INT REFERENCES dim_cohort_dates(next_cohort_date_id),
    area_id INT REFERENCES dim_area(area_id),
    course_id INT REFERENCES dim_course(course_id),
    manager_id INT REFERENCES dim_manager(manager_id)
);


INSERT INTO fact_nc_staff(
    mentees,
    mentees_staff_rating,
    daily_rate, 
    revenue, 
    staff_id, 
    next_cohort_date_id, 
    area_id, 
    course_id,
    manager_id 
) 
SELECT 
    staff.mentees, 
    staff.mentees_staff_rating,
    staff.daily_rate,
    staff.revenue,
    staff.staff_id,
    dim_cohort_dates.next_cohort_date_id,
    dim_area.area_id,
    dim_course.course_id,
    dim_manager.manager_id 
FROM staff 
JOIN dim_cohort_dates 
ON staff.next_cohort_date = dim_cohort_dates.next_cohort_date
JOIN dim_area 
ON staff.area = dim_area.area
JOIN dim_course 
ON staff.course = dim_course.course
JOIN dim_manager 
ON staff.manager = dim_manager.manager;

SELECT * FROM fact_nc_staff;
