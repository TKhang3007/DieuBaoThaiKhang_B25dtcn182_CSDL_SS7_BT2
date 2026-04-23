create database btss7_bt2;
use btss7_bt2;

create table payments (
    payment_id int auto_increment primary key,
    student_id int not null,
    amount decimal(15,2) not null
);

insert into payments (student_id, amount)
values
(1, 5000000),
(1, 7000000),
(2, 3000000),
(2, 4000000),
(2, 5000000),
(3, 2000000),
(3, 10000000);

-- code sai
SELECT SUM(total_spent)
FROM ( SELECT student_id, SUM(amount) as total_spent
	FROM Payments
	GROUP BY student_id
	HAVING SUM(amount)> 10000000 );

/* derived table la mot bang tam thoi duoc tao ra tu cau lenh select nam trong menh de from,
khong duoc luu trong database ma chi ton tai trong qua trinh thuc thi de lam du lieu trung gian cho cau truy van chinh.

trong sql, khi su dung derived table bat buoc phai co alias (ten tam) vi he thong can mot dinh danh de tham chieu den bang tam do trong cac buoc xu ly tiep theo.
neu thieu alias, mysql se khong xac dinh duoc ten bang trung gian va gay ra loi: every derived table must have its own alias. */

-- Sua lai code:
select sum(total_spent)
from (
    select student_id, sum(amount) as total_spent
    from payments
    group by student_id
    having sum(amount) > 10000000
) as vip_students;