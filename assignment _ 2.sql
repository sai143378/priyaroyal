
ASSIGNMENT_ 2 ( student management database)

--Q1 ( create a table)

CREATE TABLE Students1 (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    Marks INT CHECK (Marks BETWEEN 0 AND 100),
    AdmissionDate DATETIME DEFAULT GETDATE()
)

--Q2 ( insert records)

INSERT INTO Students1 (FirstName, LastName, DOB, Gender, Marks, AdmissionDate)
VALUES
('karun', 'kumar', '2002-06-13', 'M', 87, '2024-08-01'),
('Priya', 'sai', '2001-08-19', 'F', 95, '2024-08-19'),
('Amit', 'Verma', '1999-12-12', 'M', 68, '2024-06-24'),
('Sneha', 'Patel', '2004-04-05', 'F', 88, '2024-08-15'),
('Karan', 'Singh', '2000-06-17', 'M', 45, '2024-06-26'),
('Neha', 'Reddy', '2001-05-22', 'F', 98, '2024-08-05'),
('Arjun', 'Mehta', '1998-02-09', 'M', 53, '2024-07-09')

select * from Students1

--Q3 ( create a backup table)

SELECT * INTO Students1_Backup
FROM Students1

--Q4 == apply date functions 

--1 ( dispaly students age in years using DOB 

SELECT 
    FirstName, LastName, DOB,
    DATEDIFF(YEAR, DOB, GETDATE()) AS Age
FROM Students1

--2 ( extract year and month from admissiondate

SELECT 
    FirstName, LastName,
    YEAR(AdmissionDate) AS AdmissionYear,
    MONTH(AdmissionDate) AS AdmissionMonth
FROM Students1

--3 ( display students admitted in the last 30 days )

SELECT *
FROM Students1
WHERE AdmissionDate >= DATEADD(DAY, -30, GETDATE())

--Q5 ( apply aggregate functions )

--1 ( find the highest,lowest, and average marks)

SELECT 
    MAX(Marks) AS HighestMarks,
    MIN(Marks) AS LowestMarks,
    AVG(Marks) AS AverageMarks
FROM Students1

--2 (count the total number of male and female students)

SELECT Gender, COUNT(*) AS Total
FROM Students1
GROUP BY Gender

--3 (find the number of students born after 2000)

SELECT COUNT(*) AS StudentsBornAfter2000
FROM Students1
WHERE DOB > '2000-01-01'
