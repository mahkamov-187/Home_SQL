CREATE DATABASE course_platform;
USE course_platform;
CREATE TABLE course(CourseID INT auto_increment primary key,Title VARCHAR(200),DurationHR VARCHAR(100),Price Decimal(4,1),Rating Decimal(2,1),Enrolled INT);


INSERT INTO course(Title , DurationHR ,Price ,Rating , Enrolled) VALUES("Foundation","Aziz",200.5,1.8, 130),
                                                                       ("Data Analitika","Usmon",185.3,4.1,200),
                                                                       ("Grafik Dizayn","Ali",130.0,3.8,220),
                                                                       ("Fransuz tili","Vali",180.2,2.8,100),
                                                                       ("Arab tili","Davron",190.3,4.6,300),
                                                                       ("Tarix","Bobur",104.1,4.8,221),
                                                                       ("Ona Tili","Shaxzod",190.1,3.0,421),
                                                                       ("Mobilografiyta","Muhammad",100.1,3.8,201),
                                                                       ("You Tube","Asil",900.1,2.8,321),
                                                                       ("AI","Rahim",400.1,5.0,199);


SELECT * FROM course WHERE Price = 0;


SELECT * FROM course ORDER BY 