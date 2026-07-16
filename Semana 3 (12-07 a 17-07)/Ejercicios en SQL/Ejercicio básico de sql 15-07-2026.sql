-- Creation of the database 
create database CursoCienciasDatos;
go

-- Selección of the database
use CursoCienciasDatos
go

-- Creation for a user table
create table usuar(
id int not null,
nombre varchar(20) not null,
direc varchar(50) not null
);

-- Creation of a product table
create table produc(
id int not null, 
nombre varchar(10) not null,
clase varchar(5) not null
)
go

-- Insertion of table into the user table
insert into usuar (id, nombre, direc) values
(1, 'Juan', 'San José'),
(2, 'María', 'Alajuela'),
(3, 'Carlos', 'Heredia'),
(4, 'Ana', 'Cartago'),
(5, 'Luis', 'Puntarenas');
go

-- Selection of all data of the user table
select * from usuar;
go
