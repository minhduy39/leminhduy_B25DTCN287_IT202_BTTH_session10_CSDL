create database btth_ss10;
use btth_ss10;

-- Thao tác 1: Thiết kế tầng dữ liệu
create table Patients(
	Patient_ID varchar(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time datetime default current_timestamp
);

create table Vitals_Logs (
	Log_ID int auto_increment primary key,
    Patient_ID varchar(5),
    Heart_Rate int check(Heart_Rate>0),
    Blood_Pressure varchar(10),
    Record_Time datetime default current_timestamp,
    foreign key (Patient_ID) references Patients(Patient_ID)
);
INSERT INTO Patients (Patient_ID, Full_Name) VALUES
('BN001','Nguyen Van A'),
('BN002','Tran Thi B'),
('BN003','Le Van C'),
('BN004','Pham Thi D'),
('BN005','Hoang Van E'),
('BN006','Nguyen Thi F'),
('BN007','Tran Van G'),
('BN008','Le Thi H'),
('BN009','Pham Van I'),
('BN010','Hoang Thi K'),
('BN011','Nguyen Van L'),
('BN012','Tran Thi M'),
('BN013','Le Van N'),
('BN014','Pham Thi O'),
('BN015','Hoang Van P'),
('BN016','Nguyen Thi Q'),
('BN017','Tran Van R'),
('BN018','Le Thi S'),
('BN019','Pham Van T'),
('BN020','Hoang Thi U'),
('BN021','Nguyen Van V'),
('BN022','Tran Thi W'),
('BN023','Le Van X'),
('BN024','Pham Thi Y'),
('BN025','Hoang Van Z'),
('BN026','Nguyen Thi AA'),
('BN027','Tran Van AB'),
('BN028','Le Thi AC'),
('BN029','Pham Van AD'),
('BN030','Hoang Thi AE'),
('BN031','Nguyen Van AF'),
('BN032','Tran Thi AG'),
('BN033','Le Van AH'),
('BN034','Pham Thi AI'),
('BN035','Hoang Van AJ'),
('BN036','Nguyen Thi AK'),
('BN037','Tran Van AL'),
('BN038','Le Thi AM'),
('BN039','Pham Van AN'),
('BN040','Hoang Thi AO'),
('BN041','Nguyen Van AP'),
('BN042','Tran Thi AQ'),
('BN043','Le Van AR'),
('BN044','Pham Thi AS'),
('BN045','Hoang Van AT'),
('BN046','Nguyen Thi AU'),
('BN047','Tran Van AV'),
('BN048','Le Thi AW'),
('BN049','Pham Van AX'),
('BN050','Hoang Thi AY');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
('BN001', 80, '120/80', NOW() - INTERVAL 2 HOUR),
('BN001', 130, '140/90', NOW() - INTERVAL 1 HOUR),

('BN002', 75, '118/78', NOW() - INTERVAL 3 HOUR),
('BN002', 45, '100/60', NOW() - INTERVAL 30 MINUTE),

('BN003', 90, '125/85', NOW() - INTERVAL 1 HOUR),

('BN004', 60, '110/70', NOW() - INTERVAL 2 HOUR),
('BN004', 55, '108/68', NOW() - INTERVAL 10 MINUTE),

('BN005', 140, '150/95', NOW() - INTERVAL 5 MINUTE),

('BN006', 72, '115/75', NOW() - INTERVAL 1 DAY),

('BN007', 49, '105/65', NOW() - INTERVAL 20 MINUTE),

('BN008', 85, '120/80', NOW() - INTERVAL 2 HOUR),
('BN009', 95, '130/85', NOW() - INTERVAL 1 HOUR),
('BN010', 50, '110/70', NOW() - INTERVAL 3 HOUR),

('BN011', 78, '118/76', NOW() - INTERVAL 40 MINUTE),
('BN012', 122, '135/88', NOW() - INTERVAL 15 MINUTE),

('BN013', 88, '125/82', NOW() - INTERVAL 1 HOUR),
('BN014', 67, '115/72', NOW() - INTERVAL 2 HOUR),

('BN015', 135, '145/92', NOW() - INTERVAL 5 MINUTE),

('BN016', 70, '118/75', NOW() - INTERVAL 1 DAY),

('BN017', 82, '122/80', NOW() - INTERVAL 1 HOUR),
('BN018', 48, '100/60', NOW() - INTERVAL 10 MINUTE),

('BN019', 92, '128/84', NOW() - INTERVAL 2 HOUR),
('BN020', 76, '120/80', NOW() - INTERVAL 30 MINUTE),

('BN021', 85, '125/83', NOW() - INTERVAL 1 HOUR),
('BN022', 65, '110/70', NOW() - INTERVAL 2 HOUR),

('BN023', 120, '135/90', NOW() - INTERVAL 5 MINUTE),

('BN024', 72, '115/75', NOW() - INTERVAL 1 DAY),

('BN025', 90, '125/85', NOW() - INTERVAL 1 HOUR),
('BN026', 55, '108/68', NOW() - INTERVAL 20 MINUTE),

('BN027', 100, '130/88', NOW() - INTERVAL 2 HOUR),
('BN028', 60, '110/70', NOW() - INTERVAL 1 HOUR),

('BN029', 130, '140/90', NOW() - INTERVAL 10 MINUTE),

('BN030', 75, '120/80', NOW() - INTERVAL 3 HOUR),

('BN031', 85, '125/82', NOW() - INTERVAL 1 HOUR),
('BN032', 45, '100/60', NOW() - INTERVAL 15 MINUTE),

('BN033', 88, '120/80', NOW() - INTERVAL 2 HOUR),
('BN034', 70, '115/75', NOW() - INTERVAL 1 HOUR),

('BN035', 140, '150/95', NOW() - INTERVAL 5 MINUTE),

('BN036', 78, '118/76', NOW() - INTERVAL 1 DAY),

('BN037', 82, '122/80', NOW() - INTERVAL 1 HOUR),
('BN038', 50, '110/70', NOW() - INTERVAL 20 MINUTE),

('BN039', 92, '128/84', NOW() - INTERVAL 2 HOUR),
('BN040', 76, '120/80', NOW() - INTERVAL 30 MINUTE);

-- Thao tác 2: Tối ưu hóa truy vấn
create index idx_patient_time 
on Vitals_Logs(Patient_ID, Record_Time desc);

-- Thao tác 3: Xây dựng Dashboard hiển thị 
CREATE VIEW ER_Dashboard_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,
    COALESCE(v.Heart_Rate, 'Pending') AS Heart_Rate,
    v.Blood_Pressure,
    v.Record_Time,
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        WHEN v.Heart_Rate IS NULL THEN 'Pending'
        ELSE 'STABLE'
    END AS Urgency_Level

FROM Patients p
LEFT JOIN Vitals_Logs v
    ON p.Patient_ID = v.Patient_ID
    AND v.Record_Time = (
        SELECT MAX(v2.Record_Time)
        FROM Vitals_Logs v2
        WHERE v2.Patient_ID = p.Patient_ID
    );

select*from ER_Dashboard_View;

-- Thao tác 4: kiểm tra tính bảo mật
UPDATE ER_Dashboard_View
SET Heart_Rate = 80
WHERE Patient_ID = 'BN001';
-- Bị từ chối (ERROR)