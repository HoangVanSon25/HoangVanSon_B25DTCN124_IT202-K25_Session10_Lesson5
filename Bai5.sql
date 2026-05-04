create database He_Thong_Ao_Hoa;
use He_Thong_Ao_Hoa;


CREATE TABLE Records_North (
Record_ID INT PRIMARY KEY,
Patient_Name VARCHAR(100),
Diagnosis TEXT,
Record_Date DATE

);

-- Chi nhánh miên Nam
CREATE TABLE Records_South (
Record_ID INT PRIMARY KEY,
Patient_Name VARCHAR(100),
Diagnosis TEXT,
Record_Date DATE

);

-- Chèn dữ liệu mâu (Gốm cả trường hợp trùng ID để kiểm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28' );
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28' );

create view National_Record_View  as
select Record_ID, Patient_Name, Diagnosis,Record_Date,'North' AS Branch_Name
from Records_North

union all
select Record_ID, Patient_Name, Diagnosis,Record_Date, 'South' AS Branch_Name
from Records_South;

SELECT * FROM National_Record_View;

--  Kiểm tra trường hợp một bệnh nhân trùng mã ID ở cả hai chi nhánh. Phân tích cách View hiển thị dữ liệu này (Liệu có mất dữ liệu không?).
-- Câu tl là không bị mất dữ liệu
-- khi tạo bảng view thì nó sẽ không bị mất đi khi 2 id trùng nhau mà nó hiển thị đồng thời cả 2



