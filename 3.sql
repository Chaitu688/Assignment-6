use student;
CREATE TABLE Student (
    Rn INT PRIMARY KEY,
    Name VARCHAR(50),
    Address VARCHAR(100),
    Marks INT,
    DOB DATE,
    Batch_Code INT
);
CREATE TABLE Batch (
    Batch_Code INT PRIMARY KEY,
    Name VARCHAR(50),
    Duration VARCHAR(30),
    Description VARCHAR(100),
    Trainer_ID INT
);
CREATE TABLE Fees (
    Fees_ID INT PRIMARY KEY AUTO_INCREMENT,
    Rn INT,
    Fees_Paid INT,
    Date_Paid DATE
);
CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50),
    Address VARCHAR(100),
    Qualification VARCHAR(50),
    Experience INT,
    Domain VARCHAR(50)
);

ALTER TABLE Student
ADD CONSTRAINT FK_Student_Batch
FOREIGN KEY (Batch_Code)
REFERENCES Batch(Batch_Code);

ALTER TABLE Batch
ADD CONSTRAINT FK_Batch_Trainer
FOREIGN KEY (Trainer_ID)
REFERENCES Trainer(Trainer_ID);

ALTER TABLE Fees
ADD CONSTRAINT FK_Fees_Student
FOREIGN KEY (Rn)
REFERENCES Student(Rn);
INSERT INTO Trainer
VALUES
(1, 'Rajesh', 'Delhi', 'MCA', 8, 'Java'),
(2, 'Kiran', 'Mumbai', 'BTech', 5, 'Python');

INSERT INTO Batch
VALUES
(101, 'Java Full Stack', '6 Months', 'Advanced Java Course', 1),

(102, 'Python Full Stack', '4 Months', 'Python Development', 2);

INSERT INTO Student
VALUES
(1, 'Aman', 'Delhi', 85, '2002-05-10', 101),

(2, 'Sneha', 'Hyderabad', 90, '2001-08-15', 102);

INSERT INTO Fees (Rn, Fees_Paid, Date_Paid)
VALUES
(1, 25000, '2025-01-10'),

(2, 30000, '2025-02-15');

SELECT 
    s.Name AS Student_Name,
    s.Address,
    b.Batch_Code,
    b.Name AS Batch_Name,
    t.Trainer_Name AS Faculty_Name,
    b.Duration
FROM Student s
JOIN Batch b
ON s.Batch_Code = b.Batch_Code
JOIN Trainer t
ON b.Trainer_ID = t.Trainer_ID;

SELECT
    s.Name AS Student_Name,
    f.Fees_Paid,
    f.Date_Paid
FROM Student s
JOIN Fees f
ON s.Rn = f.Rn;

SELECT
    b.Batch_Code,
    b.Name AS Batch_Name,
    t.Trainer_ID,
    t.Trainer_Name,
    t.Address,
    t.Qualification,
    t.Experience,
    t.Domain
FROM Batch b
JOIN Trainer t
ON b.Trainer_ID = t.Trainer_ID;
