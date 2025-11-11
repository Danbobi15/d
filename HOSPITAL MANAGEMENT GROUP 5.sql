
--HOSPITAL MANAGMENT


-- GROUP 5
--Name                              ID              Section
--1. Akililu Abate                 ugr/92526/16       2
--2. Mihiret Gebrekirstose         ugr/92028/16       2
--3.Danbobi Dukale                 ugr/91602/16       2
--4.Tigist Wolde                   ugr/93995/16       2
--5.Tihtina Daniel                 ugr/93999/16       2











create database HospitalManagement;
use HospitalManagement;

create table Doctors ( DoctorID int primary key,
DoctorName varchar(100),
Specialization varchar(150), ConsulationLimit int
);

create table Patients(
PatientID int primary key,
PatientName varchar(100),
AdmissionDate date
);

create table Appointments (
AppointmentID int primary key,
DoctorID int,
PatientID int,
AppointmentDate date,
foreign key (DoctorID)
references Doctors(DoctorID),
Foreign key (PatientID)
references Patients(PatientID)
);

create table Diagnoses (
DiagnosisID int primary key,
PatientID int,
Disease varchar(100),
foreign key (PatientID)
references Patients(PatientID)
);

create table Treatments (
TreatmentID int primary key,
DiagnosisID int,
TreatmentName varchar(100),
ServiceCharge decimal(10,2),
foreign key (DiagnosisID)
references Diagnoses(DiagnosisID)
);

SELECT * FROM Doctors;

insert into Doctors  Values (001,'Dr Desta Lema' ,'Neurology', 90);
insert into Doctors  Values (002,'Dr. Mesay Guche', 'Cardiology',70);
insert into Doctors  Values (003,'Dr. Wachifa Boru', 'General Medicine', 150);
insert into Doctors  Values (004,'Dr. Desta Lema', 'Endocrinology', 100);
insert into Doctors  Values (005,'Dr. Bontu Duresa', 'Dermatology', 110);
insert into Doctors  Values (006,'Dr. Dheresa Udesa', 'Cardiology', 85);
insert into Doctors  Values (007,'Dr. Bontu Duresa', 'Neurology', 30);
insert into Doctors  Values (008,'Dr. Tariku Dukale', 'Orthopdic', 45);
insert into Doctors  Values (009,'Dr. Lali Areri', 'Nephrology', 70);
insert into Doctors  Values (010,'Dr. Geda Zenebe', 'Dentelogy', 95);

SELECT * FROM Patients;

insert into Patients values (0001,'Nuguse Tamirat','12-11-2017');
insert into Patients values (0002,'Addisu Shimelis','09-11-2017');
insert into Patients values (0003,'Genet Gebayo','08-12-2017');
insert into Patients values (0004,'Mulunesh Dulecha','10-02-2018');
insert into Patients values (0005,'Esmael Abdela','07-08-2018');
insert into Patients values (0006,'Tolosa Safo','09-11-2017');
insert into Patients values (0007,'Sabontu Duba','01-03-2018');
insert into Patients values (0008,'Bilise Dhuguma','08-11-2017');
insert into Patients values (0009,'Abdi Abebe','02-09-2017');
insert into Patients values (0010,'Abdisa Tadese','10-01-2018');

SELECT * FROM Appointments;

insert into Appointments values (022,001,0001, '12-10-2017');
insert into Appointments values (023,002,0002, '03-09-2017');
insert into Appointments values (024,003,0003, '01-10-2017');
insert into Appointments values (025,004,0004, '04-08-2017');
insert into Appointments values (026,005,0005, '06-11-2017');
insert into Appointments values (027,006,0006, '11-11-2017');
insert into Appointments values (028,007,0007, '06-09-2017');
insert into Appointments values (029,008,0008, '16-01-2018');
insert into Appointments values (031,009,0009, '05-11-2017');
insert into Appointments values (032,010,0010, '17-03-2018');

SELECT * FROM Diagnoses;

insert into Diagnoses values (41,0001, 'Heart Disease');
insert into Diagnoses values (42,0002, 'Flu');
insert into Diagnoses values (43,0003, 'Malaria');
insert into Diagnoses values (44,0004, 'TB');
insert into Diagnoses values (45,0005, 'Brain Tumor');
insert into Diagnoses values (46,0006, 'Diabetes');
insert into Diagnoses values (47,0007, 'Typhoid Fever');
insert into Diagnoses values (48,0008, 'Asthma');
insert into Diagnoses values (49,0009, 'COVID-19');
insert into Diagnoses values (50,0010, 'HIV/AIDS');

select *from treatments

insert into Treatments values (001,41, 'Heart Surgery', 50000.00);
insert into Treatments values (002,42, 'Flu Medication', 100.00);
insert into Treatments values (003,43, 'Malaria Medication', 300.00);
insert into Treatments values (004,44, 'TB Medication', 400.00);
insert into Treatments values (005,45, 'Brain Surgery', 80000.00);
insert into Treatments values (006,46, 'Insulin', 5000.00);
insert into Treatments values (007,47, 'Antibiotics', 250.00);
insert into Treatments values (008,48, 'Corticosteroids', 700.00);
insert into Treatments values (009,49, 'Supportive Care', 2000.00);
insert into Treatments values (010,50, 'ART', 1000.00);




/*SQL QUERIES*/

--1. Select all Patients admitted to the hospital.

select * from Patients;

--2. Select all doctors specializing in "Cardiology."

select * from Doctors where Specialization='Cardiology';

--3. Select all distinct diseases treated in the hospital.

select distinct Disease from Diagnoses;

--4. Select the total number of patients treated in the hospital.

select count(distinct PatientID) as TotalPatients from Diagnoses;

--5. Select the doctor's name and the number of patients they have treated.

select d.DoctorName,
count(a.PatientID) AS
NumberOfPatients
FROM Doctors d
LEFT JOIN Appointments a on d.DoctorID = a.DoctorID
GROUP BY d.DoctorID,D.DoctorName;

--6. Select only doctors who have treated more than 50 patients.

select d.DoctorName,
count(a.PatientID) AS NumberofPatients
from Doctors d
INNER JOIN Appointments a ON d.DoctorID=a.DoctorID
GROUP BY d.DoctorID,d.DoctorName 
HAVING count(a.PatientID) > 50;

--7.Select the names of all patients along with their assigned doctor.

select p.PatientName, d.DoctorName
from Patients p
join Appointments a ON P.patientID=a.patientID
join doctors d ON a.doctorID=
d.DoctorID;


--8.Select all doctors along with the number of patients they have (including doctors with no Patients).

select d.doctorName,
COUNT(a.patientID) AS
Numberofpatients
FROM Doctors d
LEFT JOIN Appointments a ON
d.doctorID=a.doctorID
GROUP BY d.doctorID,d.DoctorName;

--9. Select all doctors whose patient count exceeds their consultation limit.
 SELECT d.DoctorName, d.ConsulationLimit, sq.PatientCount
    FROM Doctors d
    INNER JOIN (
        SELECT d.DoctorID, COUNT(a.PatientID) AS PatientCount
        FROM Doctors d
        INNER JOIN Appointments a ON d.DoctorID = a.DoctorID
        GROUP BY d.DoctorID
    ) sq ON d.DoctorID = sq.DoctorID
    WHERE sq.PatientCount > d.ConsulationLimit;

--10.Select all Appointments scheduled for today.

select * from Appointments where AppointmentDate = '2017-11-11';

--11. Add a new doctor specializing in "Neurology."

insert into Doctors (DoctorID,DoctorName,
Specialization,ConsulationLimit)
values (011,'Dr.Akililu Abate','Neurology',90);




--12. Add a new patient "Getnet Dulecha" assigned to "Dr. Akililu Abate."

insert into Patients (PatientID,PatientName,AdmissionDate)
values (0012,'Getnet Dulecha', '2017-12-08');
insert into Appointments (AppointmentID,DoctorID,PatientID,Appointmentdate)
values ((select DoctorID from Doctors where DoctorName='Dr.Akililu Abate')
(select PatientID from
Patients where PatientName='Getnet Dulecha'), 2017-11-08);

--13 Reduce hospital service charges by 10%

update Treatments
SET servicecharge = servicecharge *0.9;





--14. Apply a 15% discount to patients who have more than five visits in the last year.

UPDATE Treatments
SET ServiceCharge = ServiceCharge * 0.85
WHERE DiagnosisID IN (
    SELECT d.DiagnosisID
    FROM Diagnoses d
    INNER JOIN Patients p ON d.PatientID = p.PatientID
    INNER JOIN Appointments a ON p.PatientID = a.PatientID
    WHERE a.AppointmentDate >= DATEADD(year, -1, GETDATE()) --This now has correct closing bracket.
    GROUP BY p.PatientID,d.DiagnosisID
    HAVING COUNT(*) > 5

);


--15Remove all patient who have not visted in the last two years

DELETE FROM Patients
WHERE PatientID NOT IN (
    SELECT DISTINCT PatientID 
	FROM Appointments
    WHERE AppointmentDate >=
	DATEADD(YEAR,-2, GETDATE())
);


--16. Remove all patients from doctors who have exceeded their consultation limit.
DELETE FROM Appointments
WHERE DoctorID IN (
    SELECT d.DoctorID
    FROM Doctors d
    JOIN (
        SELECT DoctorID, 
		COUNT(PatientID) AS PatientCount
        FROM Appointments
        GROUP BY DoctorID
    ) sq ON d.DoctorID = sq.DoctorID
    WHERE sq.PatientCount > 
	d.ConsulationLimit
	);


	USE HospitalManagement

SELECT * FROM Doctors 

begin transaction

update Doctors set DoctorName ='Dr.Helen Mulugeta' where DoctorID=05;
save transaction update_name;

update Doctors set DoctorName ='Dr.Adimasu Mola' where DoctorID=06;
delete from Doctors where DoctorID=02;

save transaction delete_ID;
rollback transaction delete_ID;

rollback transaction update_name; ---- ROLLBACK TO FOR ORACLE 

COMMIT transaction



CREATE LOGIN CSG5 WITH PASSWORD = '1010';
GO

CREATE USER USER5 FOR LOGIN CSG5; --- create user in side to csg1
GO

CREATE ROLE CSG5;  
GO 
SP_ADDROLEMEMBER 'CSG5' , 'USER5'; --- set proceduer 
GO
-- RECORD , UPDATE, this is our grant. it is used to give a user or role permission 
----REVOkE removed a previously granted permission 
GRANT SELECT, insert ON Doctors TO USER5 WITH GRANT OPTION 
GO 

REVOKE GRANT OPTION FOR SELECT ON Doctors FROM USER5 CASCADE 
GO 

use HospitalManagement
SELECT * FROM Doctors 