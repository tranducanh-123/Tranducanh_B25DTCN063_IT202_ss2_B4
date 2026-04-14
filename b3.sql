create database customer;
  use customer ;
  create table customer(
  customerId int primary key,
  fullName varchar(50) not null,
  email varchar(50) not null unique
  
  );
  create table oders(
  oderID int primary key,
  oderDate datetime not null,
  total decimal(19,4) not null check(total>=0),
 customerId int not null,
 constraint fk_customer_oder foreign key (customerId) references customer(customerId)
  );