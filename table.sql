create table user(
    id int primary key auto_increment,
    name varchar(200),
    contactNumber varchar(200),
    email varchar(200),
    password varchar(200),
    status varchar(200),
    role varchar(200),
    UNIQUE (email)
);

insert into user(name,contactNumber,email,password,status,role) values('Admin','1234567890','admin@gmail.com','admin123','true','admin');

create table category(
    id int NOT NULL auto_increment,
    name varchar(255) not null,
    primary key(id)
);
create table product(
    id int not null auto_increment,
    name varchar(255) not null,
    categoryId integer not null,
    description varchar(20),
    price integer,
    status varchar(20),
    primary key(id)
);
create table bill(
    id int not null auto_increment,
    uuid varchar(200) not null,
    name varchar(255) not null,
    email varchar(255) not null,
    contactNumber varchar(20) not null,
    paymentMethod varchar(20) not null,
    total int not null,
    productDetails varchar(50) not null,
    createdBy varchar(255) not null,
    primary key(id)
);