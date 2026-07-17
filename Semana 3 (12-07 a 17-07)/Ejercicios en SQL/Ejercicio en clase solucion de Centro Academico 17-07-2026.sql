--Creation of the database for the academic center
create database CentroAcademinoEjerc2
go

--Seleccion or usage of the database created before
use CentroAcademinoEjerc2
go

--Creation of the table for students information
create table alumno (
codigoAlumno smallint primary key identity(1,1),
dni char(15) unique not null,
nombre varchar(20) not null,
apellidos varchar(50) not null,
domicilio varchar(100) not null,
telefono char(15)
)

--Creation of the table for assignments information
create table asignatura (
codigoAsignatura smallint primary key identity(1,1),
nombre varchar(50) not null,
calificacion int not null,
descripcion varchar(50) not null
)

--Creation of the table for professors information
create table profesor (
codigoProfesor smallint primary key identity(1,1),
nombre varchar(20) not null,
apellidos varchar(50) not null,
aula char(20) not null
)
