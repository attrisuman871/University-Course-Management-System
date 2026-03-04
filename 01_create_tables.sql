Create table Department 
	(DepartmentID	Char(3)	Not null,
	 DepartmentName	Varchar(30)	Not Null,
	 DepartmentLocation	Varchar(30)	Not Null,
	 PRIMARY KEY(DepartmentID));

Create Table Classroom
	(ClassroomID	Varchar(5)	Not Null,
	 BuildingName	Varchar(30)	Not Null,
	 RoomNumber	Numeric(3)	Not Null,
	 Capacity	Numeric(3)	Not Null,
	 PRIMARY KEY(ClassroomID));

Create Table Instructor 
	(InstructorID	char(4)	Not Null,
	 InstructorName	Varchar(60)	Not Null,
	 Email	Varchar(30)	Not Null,
	 Title	Varchar(30)	Not Null,
	 PRIMARY KEY(InstructorID));

Create Table Course
	(CourseID	Char(4)	Not Null,
	 CourseName	Varchar(30)	Not Null,
	 Credits	Numeric(1)	Not null,
	 InstructorID	char(4)	Not Null,
	 ClassroomID	Varchar(5)	Not Null,
	 DepartmentID	char(3)	Not Null,
	 PRIMARY KEY(CourseID),
	 FOREIGN KEY(InstructorID)	REFERENCES	Instructor(InstructorID) ON UPDATE CASCADE,
	 FOREIGN KEY(ClassroomID)	REFERENCES Classroom(ClassroomID) ON UPDATE CASCADE,
	 FOREIGN KEY(DepartmentID)	REFERENCES Department(DepartmentID));


Create Table Student
	(StudentID	Char(4)	Not Null,
	 StudentName	Varchar(60)	Not Null,
	 StudentEmail	Varchar(30)	Not Null,
	 Major	Varchar(30)	Not Null,
	 DepartmentID	Char(3)	Not Null,
	 PRIMARY KEY(StudentID),
	 FOREIGN KEY(DepartmentID)	REFERENCES Department(DepartmentID));


Create Table Enrollment 
	(StudentID	Char(4)	Not Null,
	 CourseID	Char(4)	Not Null,
	 Grade	Varchar(5)	Not Null,
	 Semester	Varchar(30)	Not Null,
	 PRIMARY KEY(StudentID, CourseID),
	 FOREIGN KEY(StudentID) REFERENCES Student(StudentID),
	 FOREIGN KEY(CourseID)	REFERENCES Course(CourseID));

