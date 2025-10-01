create database if not exists University;


CREATE TABLE students (
    studentID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    SSN INT UNIQUE NOT NULL,
    Gender CHAR(1),
    LevelNumber INT NOT NULL,
    GPA FLOAT CHECK (GPA <= 4),
    FacultyID INT NOT NULL,
    FOREIGN KEY (FacultyID)
        REFERENCES Faculty (FacultyID)
);
 
alter table students 
change FirstName FirstName varchar(20) not null ;

alter table students 
modify column Gender enum('M','F');

alter table students
modify column SSN bigint;


CREATE TABLE Faculty (
    FacultyID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    FacultyName VARCHAR(225)
);
    
    
CREATE TABLE Instructor (
    InstructorID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    InstructorName VARCHAR(20),
    Age INT,
    Gender CHAR(1),
    Salary DECIMAL(18 , 2 )
);
        
alter table Instructor
modify column Gender enum('M','F');
    
alter table instructor
modify column Salary float;


CREATE TABLE Courses (
    CourseID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(225),
    CreditHours INT
);
        
alter table Courses
change column CreditHours CreditHours int default 2;

        
CREATE TABLE students_courses (
    scID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    studentID INT NOT NULL,
    CourseID INT NOT NULL,
    FOREIGN KEY (studentID)
        REFERENCES students (studentID)
        ON DELETE CASCADE,
    FOREIGN KEY (CourseID)
        REFERENCES Courses (CourseID)
);
        
alter table students_courses 
add Grade varchar(20);

alter table students_courses 
modify column Grade char(2) check(Grade in('A','A+','B','B+','C','C+','D','D+','F'));


CREATE TABLE instructor_courses (
    icID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    InstructorID INT NOT NULL,
    CourseID INT NOT NULL,
    FOREIGN KEY (InstructorID)
        REFERENCES instructor (InstructorID),
    FOREIGN KEY (CourseID)
        REFERENCES Courses (CourseID)
);
        

        
CREATE TABLE faculty_course (
    fcID INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    FacultyID INT NOT NULL,
    CourseID INT NOT NULL,
    FOREIGN KEY (FacultyID)
        REFERENCES faculty (FacultyID),
    FOREIGN KEY (CourseID)
        REFERENCES Courses (CourseID)
);
            
INSERT INTO Instructor(InstructorID,InstructorName,Age,Gender,Salary) VALUES
 (1,'Khaled Sayed',48,'M',11000);
 
 
INSERT INTO Instructor VALUES
 (2,'Ahmed Essam',37,'M',9000),
 (3,'Ayman Kadry',51,'M',15000),
 (4,'Omer Gamal',44,'M',12000),
 (5,'Adham Osman',48,'M',8000),
 (6,'Mazen Ahmed',40,'M',16000),
 (7,'Madiha Elyazal',54,'F',17000),
 (8,'Abeer Mstafa',35,'F',7000),
 (9,'Noha Hatem',40,'F',10000),
 (10,'Amany Hamdy',46,'F',15000),
 (11,'Mohammed Gamal',49,'M',9000);


INSERT INTO courses VALUES
(1,'Physics',3),
(2,'Organic Chemistry',2),
(3,'Botany',3),
(4,'Probability Theory',2),
(5,'Data structure',2),
(6,'Database',2),
(7,'Data Science',3),
(8,'Algebra',2),
(9,'Art History',2),
(10,'Architectural construction',2),
(11,'Designing',3);


insert into faculty values 
(1,'science'),
(2,'Artificial Intellegence And Computer Science'),
(3,'Pharmacy'),
(4,'Fine Arts');

INSERT INTO students Values
(1,'Nada','Ahmed',30301020703062,'F',2,3.1,2),
(2,'Ahmed','Sayed',30203040010789,'M',1,2.3,1),
(3,'Hager','Mostafa',304010506876,'F',3,3.9,3),
(4,'Youssef','Reda',30206010578655,'M',1,2,2),
(5,'Mohamed','Adel',30103060203456,'M',3,1.9,4),
(6,'Walid','Magdy',30503080203567,'M',1,3.3,1),
(7,'Sherif','Gaber',30305010206178,'M',3,3.5,3),
(8,'wael','Ahmed',30304050601046,'M',2,2.7,4),
(9,'Noha','Mostafa',30405020105467,'F',2,2.9,1),
(10,'Nour','Ali',30502050104411,'F',3,3.7,2),
(11,'Mariem','Abdelhamed',30103020204078,'F',4,3.1,1),
(12,'Salma','Essam',30305036285678,'F',4,3.8,2),
(13,'Aya','Tamer',30406070102756,'F',4,3,4),
(14,'Sara','Mazen',30304010204075,'F',1,3.9,1),
(15,'Ali','Tarek',30301020853674,'M',3,2.5,4);


INSERT INTO faculty_course values
(1,1,1),
(2,1,4),
(3,1,6),
(4,2,5),
(5,2,6),
(6,2,7),
(7,2,8),
(8,3,1),
(9,3,2),
(10,3,3),
(11,4,9),
(12,4,10),
(13,4,11);


insert into instructor_courses values
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,5,7),
(7,6,6),
(8,7,8),
(9,8,9),
(10,9,10),
(11,10,10),
(12,11,11);

insert into students_courses values
(1,1,1,'B'),
(2,1,2,'C+'),
(3,1,3,'B+'),
(4,2,1,'B'),
(5,2,4,'A'),
(6,2,6,'B+'),
(7,3,6,'B'),
(8,3,7,'B+'),
(9,4,5,'A'),
(10,4,8,'C+'),
(11,5,9,'B'),
(12,6,10,'C'),
(13,7,11,'D'),
(14,8,5,'B'),
(15,9,7,'F'),
(16,10,4,'B+'),
(17,11,1,'B+'),
(18,12,10,'D'),
(19,13,6,'A+'),
(20,14,2,'B'),
(21,15,3,'A');


UPDATE instructor 
SET 
    Salary = 10000
WHERE
    InstructorID = 11;
    
    
SELECT 
    *
FROM
    students;
    
    
SELECT 
    *
FROM
    courses;
    
SELECT DISTINCT
    Salary
FROM
    instructor;
    
    
SELECT 
    *
FROM
    instructor
ORDER BY Salary DESC
LIMIT 5;

SELECT 
    FirstName, LastName
FROM
    students
WHERE
    studentID = 7;
    
SELECT 
    InstructorName
FROM
    instructor
WHERE
    Age > 40 AND Gender = 'F';
    
SELECT 
    *
FROM
    students
WHERE
    Gender = 'F' OR GPA > 3;
    
SELECT 
    StudentID, FirstName
FROM
    students
WHERE
    LastName IN ('Ahmed' , 'Mostafa');
    
SELECT 
    *
FROM
    instructor
WHERE
    InstructorName LIKE '%O%';
    
    
SELECT 
    *
FROM
    students
WHERE
    FirstName LIKE '_a%';
    
    
SELECT 
    *
FROM
    students
WHERE
    GPA BETWEEN 2.5 AND 3.5;
    
SELECT 
    *
FROM
    students_courses
WHERE
    CourseID IS NULL;
    
SELECT 
    FirstName, FacultyID
FROM
    students
WHERE
    EXISTS( SELECT 
            CourseID
        FROM
            students_courses
        WHERE
            students_courses.studentID = students.studentID);
            
SELECT 
    COUNT(StudentID) AS StudentsNumber
FROM
    students;
    
SELECT 
    COUNT(DISTINCT LastName)
FROM
    students;
SELECT 
    COUNT(*)
FROM
    instructor;
SELECT 
    SUM(Salary)
FROM
    instructor;
    
SELECT 
    MIN(GPA) AS leastGPA
FROM
    students;
    
SELECT 
    MAX(GPA) AS maxGPA
FROM
    students;
    
SELECT 
    AVG(Salary) AS average_salaries
FROM
    instructor;
    
SELECT 
    ROUND(AVG(Salary), 2) AS average_salaries
FROM
    instructor;
    
SELECT 
    *
FROM
    students
ORDER BY GPA DESC;

SELECT 
    FacultyID, COUNT(FacultyID) AS StudentsNumber
FROM
    students
GROUP BY FacultyID;

SELECT 
    LastName, COUNT(LastName) AS NamesNumber
FROM
    students
WHERE
    GPA > 3
GROUP BY LastName
HAVING COUNT(LastName) < 2
ORDER BY LastName;

SELECT 
    i.InstructorName, i.InstructorID, e.CourseID
FROM
    instructor i
        JOIN
    instructor_courses e ON i.InstructorID = e.InstructorID;
    
SELECT 
    a.studentID,
    a.CourseID,
    a.Grade,
    b.CourseName,
    b.CreditHours
FROM
    students_courses a
        LEFT JOIN
    courses b ON a.CourseID = b.CourseID;
    
SELECT 
    c.FacultyID, d.CourseName, d.CreditHours
FROM
    faculty_course c
        RIGHT JOIN
    courses d ON c.CourseID = d.CourseID;
    
SELECT 
    f.studentID, f.FirstName, g.FacultyName, j.CourseName
FROM
    students f
        JOIN
    faculty g ON f.FacultyID = g.FacultyID
        JOIN
    faculty_course h ON g.FacultyID = h.FacultyID
        JOIN
    courses j ON h.CourseID = j.CourseID
;
    


