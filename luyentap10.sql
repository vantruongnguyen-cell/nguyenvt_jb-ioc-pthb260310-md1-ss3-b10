create table Employees (
    emp_id int primary key,
    name varchar(100) not null,
    dob date,
    department_id int
);

create table Departments (
    department_id int primary key,
    department_name varchar(100) not null
);

create table Projects (
    project_id int primary key,
    project_name varchar(150) not null,
    start_date date,
    end_date date
);

create table EmployeeProjects (
    emp_id int,
    project_id int,
    primary key (emp_id, project_id),
    foreign key (emp_id)
    	references Employees(emp_id),
    foreign key (project_id)
    	references Projects(project_id)   
);
