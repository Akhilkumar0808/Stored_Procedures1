use 46rdb;


CREATE TABLE Sweet (
    sweet_id INT PRIMARY KEY,
    sweet_name VARCHAR(50),
    price DECIMAL(6,2)
);
INSERT INTO Sweet VALUES
(1, 'Gulab Jamun', 25.00),
(2, 'Rasgulla', 20.00),
(3, 'Kaju Katli', 45.00),
(4, 'Laddu', 15.00),
(5, 'Jalebi', 18.00),
(6, 'Barfi', 30.00),
(7, 'Soan Papdi', 22.00),
(8, 'Peda', 28.00),
(9, 'Mysore Pak', 35.00),
(10, 'Cham Cham', 26.00),
(11, 'Malai Sandwich', 40.00),
(12, 'Rabri', 32.00),
(13, 'Balushahi', 24.00),
(14, 'Kheer', 27.00),
(15, 'Milk Cake', 33.00);
select * from sweet;

delimiter $$
create procedure getswt(in sid int,out sname varchar(20))
begin
select sweet_name into sname from sweet
where sweet_id=sid;
end $$
delimiter ;

set @sname='';
call getswt(13,@sname);

select @sname as output;

delimiter //
create procedure getswtdetails(inout sname varchar(20))
begin 
select sweet_id into sname from sweet
where sweet_name =sname;
end //
delimiter ;
select * from sweet;

set @sname='Rasagulla';
call getswtdetails(@sname);
select @sname;

delimiter //
create procedure pn(in sid int,out sname varchar(20),inout gsname varchar(20))
begin 
select sweet_name into sname from sweet
where sweet_id=sid;
select sweet_id into gsname from sweet
where sweet_name=gsname;
end //
delimiter ;

set @sid='';
set @sname='';
set @gsname='Gulab Jamun';
call pn(1,@sname,@gsname);
select @sname,@gsname;

delimiter //
create procedure getSweetPrice(inout sname varchar(50),
    out sprice decimal(6,2))
begin
    select price into sprice
    from sweet
    where sweet_name = sname;
    set sname = UPPER(sname);
end //
delimiter ;

set @sname='Rabri';
call getSweetPrice(@sname, @sprice);
select @sname as Sweet_Name, @sprice as Sweet_Price;



