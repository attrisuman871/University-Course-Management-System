INSERT Into Department Values ('D01', 'Computer Science', 'Tech Building');
INSERT Into Department Values ('D02', 'Mathematics', 'Math Hall');
INSERT Into Department Values ('D03', 'Physics', 'Science Center');
INSERT Into Department Values('D04', 'Chemistry', 'Chemistry Lab');
INSERT Into Department Values('D05','Biology','Biology Block');

INSERT Into Classroom Values('CR101','Science Hall', '101','50');
INSERT Into Classroom Values('CR102','Math Building', '202','40');
INSERT Into Classroom Values('CR103','Physics Center','303','35');
INSERT Into Classroom Values('CR104','Chemistry Lab','404','30');
INSERT Into Classroom Values('CR105','Biology Block','505','45');

INSERT Into Instructor Values('I001','Dr. Alan Turing','alan.turing@university.edu','Professor');
INSERT Into Instructor Values('I002','Dr. Emmy Noether','emmy.noether@university.edu','Associate Professor');
INSERT Into Instructor Values('I003','Dr. Isaac Newton','isaac.newton@university.edu','Professor');
INSERT Into Instructor Values('I004','Dr. Marie Curie','marie.curie@university.edu','Professor');
INSERT Into Instructor Values('I005','Dr. Gregor Mendel','gregor.mendel@university.edu','Associate Professor');

INSERT Into Course Values('C101','Data Structures','3','I001','CR101','D01');
INSERT Into Course Values('C102','Calculus I','4','I002','CR102','D02');
INSERT Into Course Values('C103','Classical Mechanics','4','I003','CR103','D03');
INSERT Into Course Values('C104','Organic Chemistry','4','I004','CR104','D04');
INSERT Into Course Values('C105','Genetics','3','I005','CR105','D05');

INSERT Into Student Values('S001','Alice Johnson','alice.johnson@university.edu','Computer Science','D01');
INSERT Into Student Values('S002','Bob Smith','bob.smith@university.edu','Mathematics','D02');
INSERT Into Student Values('S003','Carol White','carol.white@university.edu','Physics','D03');
INSERT Into Student Values('S004','David Brown','david.brown@university.edu','Chemistry','D04');
INSERT Into Student Values('S005','Eve Black','eve.black@university.edu','Biology','D05');

INSERT Into Enrollment Values('S001','C101','A','Fall 2023');
INSERT Into Enrollment Values('S001','C102','B','Fall 2023');
INSERT Into Enrollment Values('S002','C102','A-','Fall 2023');
INSERT Into Enrollment Values('S002','C103','B+','Fall 2023');
INSERT Into Enrollment Values('S003','C103','B','Fall 2023');
INSERT Into Enrollment Values('S003','C104','A','Fall 2023');
INSERT Into Enrollment Values('S004','C104','B-','Fall 2023');
INSERT Into Enrollment Values('S004','C105','C+','Fall 2023');
INSERT Into Enrollment Values('S005','C101','A-','Fall 2023');
INSERT Into Enrollment Values('S005','C105','B+','Fall 2023');