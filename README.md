Instructions for today's sprint can be found at: https://l2c.northcoders.com/courses/data-toolkit/data-warehousing

Here is the schema for the data warehouse:

```sql

Table dim_staff_data {
  staff_id integer [primary key]
  first_name varchar
  last_name varchar
}

Table dim_cohort_dates {
  next_cohort_date_id integer [primary key]
  next_cohort_date text
}

Table dim_area {
  area_id integer [primary key]
  area varchar
}
Table dim_course {
  course_id integer [primary key]
  course varchar
}
Table dim_manager {
    manager_id integer [primary key]
    manager varchar
}
Table fact_nc_staff {
    fact_id integer [primary key]
    mentees integer
    mentees_staff_rating integer
    daily_rate float
    revenue float
    staff_id integer
    next_cohort_date_id integer
    area_id integer
    course_id integer
    manager_id integer
}


Ref: fact_nc_staff.staff_id < dim_staff_data.staff_id
Ref: fact_nc_staff.next_cohort_date_id < dim_cohort_dates.next_cohort_date_id
Ref: fact_nc_staff.area_id < dim_area.area_id
Ref: fact_nc_staff.course_id < dim_course.course_id
Ref: fact_nc_staff.manager_id < dim_manager.manager_id

```

See data_warehouse_schema.png for a visual representation of the schema.