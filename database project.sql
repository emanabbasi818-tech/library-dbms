create database library;
use library;
create table staff( staff_id int primary key, name varchar(50), role varchar(30),
email varchar(50), phone varchar(15));
create table librarian( staff_id int primary key, joining_date date,
staff_type varchar(30), foreign key (staff_id) references staff(staff_id));
create table assistant_librarian( staff_id int primary key, joining_date date,
staff_type varchar(30), foreign key (staff_id) references staff(staff_id));
create table members( member_id int primary key, name varchar(50),
address varchar(100), phone varchar(15), email varchar(50), membership_type varchar(30), membership_date date);
create table student( member_id int primary key, department varchar(30),
enrolled_year int, foreign key (member_id) references members(member_id));
create table faculty(member_id int primary key, department varchar(50), designation varchar(30),
hire_date date, foreign key (member_id) references members(member_id));
use library;
CREATE TABLE publisher (
    publisher_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100),
    phone VARCHAR(15)
);
CREATE TABLE author (
    author_id INT PRIMARY KEY,
    name VARCHAR(50),
    bio TEXT,
    contact VARCHAR(50)
);
CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    ISBN VARCHAR(20),
    price DECIMAL(10,2),
    course VARCHAR(50),
    publisher_id INT,
    author_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id),
    FOREIGN KEY (author_id) REFERENCES Author(author_id)
);
create table transactions( transactions_id int primary key, book_id int, member_id int, issue_date date, return_date date,
fine_amount decimal(10,2), staff_id int, status varchar(20), foreign key (book_id) references book(book_id), 
foreign key (member_id) references members(member_id), foreign key (staff_id) references staff(staff_id));
create table issue( transactions_id int primary key, handled_by int, status varchar(20), 
foreign key (transactions_id) references transactions (transactions_id), foreign key (handled_by) references staff (staff_id));
create table returnBook(transactions_id int primary key, handled_by int, status varchar(20), 
foreign key (transactions_id) references transactions (transactions_id), foreign key (handled_by) references staff (staff_id));
insert into staff values(1, 'Harib', 'Librarian', 'harib@gmail.com', '0300');
insert into staff values(2, 'Haroon', 'Assisstant', 'haroon@gmail.com', '0311');
insert into staff values(3, 'Salar', 'Librarian' , 'salar@gmail.com', '0322');
insert into staff values(4, 'Hina', 'Assisstant', 'hina@gmail.com', '0333');
insert into staff values(5, 'Ramsha', 'Librarian', 'ramsha@gmail.com', '0344');
insert into librarian values(1,'2020-01-01', 'Senior');
insert into librarian values(3,'2019-6-15', 'Senior');
insert into librarian values(5, '2021-03-10', 'Junior');
insert into assistant_librarian values(2, '2022-05-01', 'Junior'), (4, '2023-07-20', 'Junior');
insert into members values(101, 'Ahmed', 'Lahore', '0301', 'ahmed@gmail.com', 'student', '2023-01-01');
insert into members values(102, 'Fatima', 'Karachi', '0302', 'fatima@gmail.com', 'student', '2023-02-01');
insert into members values(103, 'Bilal', 'Islamabad', '0303', 'bilal@gmail.com', 'faculty', '2022-03-01');
insert into members values(104, 'Ayesha', 'Lahore', '0304', 'ayeha@gmail.com', 'student', '2023-04-01');
insert into members values(105, 'Zain', 'Karachi', '0305', 'zain@gmail.com', 'faculty', '2022-05-01');
insert into student values(101, 'CS', 2023);
insert into student values(102, 'IT', 2023);
insert into student values(104, 'SE', 2022);
insert into faculty values(103, 'CS', 'Professor', '2018-01-01');
insert into faculty values(105, 'IT', 'Lecturer', '2019-06-01');
use library;
insert into publisher values(1,'Oxford', 'UK', '1111');
insert into publisher values(2, 'Pearson', 'USA', '2222');
insert into publisher values(3, 'McGraw Hill', 'Germany', '3333');
insert into publisher values(4, 'Springer', 'Germany', '4444');
insert into publisher values(5, 'Cambridge', 'UK', '5555');
insert into author values(1, 'John Smith', 'DB Expert', '9991');
insert into author values(2, 'David Miller', 'OS Expert', '9992');
insert into author values(3, 'Sara khan', 'AI Specialist', '9993');
insert into author values(4, 'Ali Raza', 'Networking Expert', '9994');
insert into author values(5, 'Farah Inam', 'Math Writer', '9995');
insert into Book values(1, 'DBMS', 'ISBN001', 500, 'CS', 1,1);
insert into Book values(2, 'Operating System', 'ISBN002', 600, 'CS', 2,2);
insert into Book values(3, 'Artificial Intelligence', 'ISBN003',700, 'AI', 3,3);
insert into Book values(4, 'Computers Network', 'ISBN004', 550 , 'IT', 4,4);
insert into Book values(5, 'Discrete Math', 'ISBN005', 450, 'Math', 5,5);
insert into transactions values(1,1,101, '2024-01-01', '2024-01-10', 50, 1,  'Returned');
insert into transactions values(2,2,102, '2024-02-01', '2024-02-12', 30, 2, 'Returned');
insert into transactions values(3,3,103, '2024-03-01', NULL, 0, 3, 'Issued');
insert into transactions values(4,4,104, '2024-03-10', '2024-03-20', 20, 4, 'Returned');
insert into transactions values(5,5,105, '2024-04-01', NULL, 0, 5, 'Issued');
insert into issue values(3,3, 'Issued');
insert into issue values(5,5, 'Issued');
insert into returnBook values(1,1, 'Returned');
insert into returnBook values(2,2, 'Returned');
insert into returnBook values(4,4, 'Returned');
select * from Book;
select title,price from Book;
use library;
select * from members where membership_type = 'student' and address = 'Lahore';
select * from Book where course = 'IT' OR course = 'CS';
select * from transactions where not status = 'Returned';
select * from transactions where issue_date between '2024-01-01' and '2024-03-31';
select * from Book where course in('SE', 'AI');
select * from transactions where return_date is null;
select count(*) as total_books from book;
select sum(fine_amount) as total_fine from transactions;
select avg(price) as avg_price from Book;
select max(price) as Max_price, min(price) as Min_price from Book;
select member_id, count(*) as total_transactions from transactions group by member_id having count(*)>=1;
select name,title from transactions inner join Members 
on transactions.member_id = members.member_id inner join Book on transactions.book_id = Book.book_id;
alter table members rename column name to members_name;
alter table publisher rename column name to publisher_name;
alter table author rename column name to author_name;
select members_name, transactions_id from members left join transactions on members.member_id = transactions.member_id;
select title, transactions_id from book right join transactions on Book.book_id = transactions.book_id;
alter table staff rename column  name to staff_name;
select staff_name, transactions_id, status from transactions join staff on transactions.staff_id = staff.staff_id;
create view memberbookview as select members_name, title, status from transactions join members 
on transactions.member_id = members.member_id join Book on transactions.book_id = Book.book_id;
select * from memberbookview;
drop view memberbookview;
update members set address = 'Islamabad' where member_id = 101;
create index idx_book_title on Book(title);
select members_name, sum(transactions.fine_amount) as total_fine from transactions 
join members on transactions.member_id = members.member_id group by members_name;
use library;
select * from staff;
select staff_name, role from staff;
select members_name, email from members;
select title from Book where course = 'CS' and price > 500;
select * from transactions where not status = 'Issued';
select * from Book where course in('CS', 'IT', 'AI');
select * from transactions where return_date is null;
select members_name , count(book_id) as books_borrowed from transactions join members on transactions.member_id = members.member_id 
group by members_name having count(book_id)>1;
select members_name , sum(fine_amount) as total_fine from transactions join members on transactions.member_id = members.member_id 
group by members_name having sum(fine_amount) > 0;
select members_name, title from members join transactions on members.member_id = transactions.member_id 
join Book on transactions.book_id = Book.book_id;
select transactions_id , staff_name from transactions join staff on transactions.staff_id = staff.staff_id;
select * from staff;
select members_name , transactions_id from members left join transactions on members.member_id = transactions.member_id;
select title, price, transactions_id , return_date , issue_date from transactions
right join Book on transactions.book_id = Book.book_id; 
select members_name , address , email, membership_type , transactions_id , book_id , issue_date
from members inner join transactions on members.member_id = transactions.member_id;