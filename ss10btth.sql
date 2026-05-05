create table Patient(
	Patient_ID varchar(5) primary key,
	Full_Name varchar(100) not null,
	Admission_Time datetime default current_timestamp
);

create table Vitals_Logs (
	Log_ID int primary key auto_increment,
	Patient_ID varchar(5) not null,
	Heart_Rate int not null check (Heart_Rate > 0),
	Blood_Pressure varchar(10),
	Record_Time datetime default current_timestamp,
	foreign key (Patient_ID) references Patient(Patient_ID)
);

INSERT INTO Patients (Patient_ID, Full_Name)
VALUES
	('BN001','Nguyen Van A'), ('BN002','Tran Thi B'), ('BN003','Le Van C'),
	('BN004','Pham Thi D'), ('BN005','Hoang Van E'), ('BN006','Vu Thi F'),
	('BN007','Dang Van G'), ('BN008','Bui Thi H'), ('BN009','Do Van I'),
	('BN010','Nguyen Thi K'),

	('BN011','Tran Van L'), ('BN012','Le Thi M'), ('BN013','Pham Van N'),
	('BN014','Hoang Thi O'), ('BN015','Vu Van P'), ('BN016','Dang Thi Q'),
	('BN017','Bui Van R'), ('BN018','Do Thi S'), ('BN019','Nguyen Van T'),
	('BN020','Tran Thi U'),

	('BN021','Le Van V'), ('BN022','Pham Thi W'), ('BN023','Hoang Van X'),
	('BN024','Vu Thi Y'), ('BN025','Dang Van Z'), ('BN026','Bui Thi AA'),
	('BN027','Do Van AB'), ('BN028','Nguyen Thi AC'), ('BN029','Tran Van AD'),
	('BN030','Le Thi AE'),

	('BN031','Pham Van AF'), ('BN032','Hoang Thi AG'), ('BN033','Vu Van AH'),
	('BN034','Dang Thi AI'), ('BN035','Bui Van AJ'), ('BN036','Do Thi AK'),
	('BN037','Nguyen Van AL'), ('BN038','Tran Thi AM'), ('BN039','Le Van AN'),
	('BN040','Pham Thi AO'),

	('BN041','Hoang Van AP'), ('BN042','Vu Thi AQ'), ('BN043','Dang Van AR'),
	('BN044','Bui Thi AS'), ('BN045','Do Van AT'), ('BN046','Nguyen Thi AU'),
	('BN047','Tran Van AV'), ('BN048','Le Thi AW'), ('BN049','Pham Van AX'),
	('BN050','Hoang Thi AY');

-- Tạo index trong bảng Vitals_Logs
create index idx_patient_record_time
on Vitals_Logs (Patient_ID , Record_Time);

explain ANALYZE select * from Vitals_Logs;

-- Xây dựng Dashboard hiển thị
create view ER_Dashboard_View
as select
	p.Full_name,
	COALESCE(cast(Heart_Rate as char), 'PENDING' ),
	case
		when v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
		else 'STABLE'
		end as Urgency_Level
from Vitals_Logs v
join Patient p
on v.Patient_ID = p.Patient_ID