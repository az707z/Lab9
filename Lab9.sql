Create Database capstone;
use capstone;
CREATE TABLE Category
(
    category_id int NOT NULL PRIMARY KEY,
    category_name varchar(55) NOT NULL
);
Create table Merchant
(
    merchant_id  INT PRIMARY KEY ,
    merchant_name varchar(55) not null
);

Create table Product
(
    product_id INT PRIMARY KEY,
    product_name varchar(60) not null,
    price double not null,
    category_id int not null,
    foreign key (category_id) REFERENCES Category(category_id)
);


create table Merchant_stock
(
    merchant_stoke_id int primary key,
    stock int not null,
    product_id int not null,
    merchant_id int not null,
    FOREIGN KEY(product_id) REFERENCES Product (product_id),
        FOREIGN KEY(merchant_id) REFERENCES Merchant (merchant_id)
);


insert into Category
values (1,'Books');
insert into Category
values (2,'Electronic');

insert into Merchant
values (1,'Jarir'),
       (2 , 'extra');

insert into Product
values (1 , 'Apply watch',1349.99 , 2),
       (2,'The hunger games' , 399.99 , 1);

insert into Merchant_stock
values (1 , 50 , 1 , 2 ),
       (2 , 30 , 2 , 1 );


Select * from Merchant_stock;
select * from Merchant;
select * from Product;
select * from Category;
