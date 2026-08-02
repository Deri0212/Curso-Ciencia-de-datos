/*
  Request to drop the whole database if it exist, so it 
  can start clean again the database
  Consulta para borrar toad la base de datos si esta existe, 
  para poder empezar en limpia la base de datos
*/
drop database if exists db_matricula_universidad;
go

/*
  Request to create the database for managing the university 
  registration process
  Consulta para crear la base de datos para manejar el proceso 
  de matricula de la universidad
*/
create database db_matricula_universidad;
go

/*
  Request to use the database
  Consulta para usar la base de datos
*/
use db_matricula_universidad;
go


/*
=================================================
  Table creation
  Creacion de tablas
=================================================
*/


--Creation of the table 'estudiante'
--Creacion de la tabla 'estudiante'
create table estudiante(
    num_carne int not null,
    nombre varchar(20) not null,
    apellido1 varchar(20) not null, 
    apellido2 varchar(20) not null,
    carrera varchar(50) not null,
    email varchar(40) unique not null,
    direccion text not null,
    telefono varchar(15) unique not null,
    primary key (num_carne)
);
go

--Creation of the table 'matricula'
--Creacion de la tabla 'matricula'
create table matricula(
    id_matricula smallint identity(1,1) not null,
    año smallint not null,
    periodo varchar(20) not null,
    id_estudiante int not null,
    id_grupo char(6) not null,
    primary key (id_matricula)
);
go

--Creation of the table 'grupo'
--Creacion de la tabla 'grupo'
create table grupo(
    cod_grupo char(6) not null,
    nombre varchar(20) not null,
    modalidad varchar(14) not null,
    id_profesor smallint not null,
    id_curso char(7) not null,
    id_aula char(8) default null,
    primary key(cod_grupo)
);
go

--Creation of the table 'curso'
--Creacion de la tabla 'curso'
create table curso(
    id_curso char(7) not null,
    carrera varchar(40) not null,
    nombre varchar(40) not null,
    creditos tinyint not null,
    primary key (id_curso)
);
go

--Creation of the table 'horario'
--Creacion de la tabla 'horario'
create table horario(
    id_horario smallint identity(1,1) not null,
    dia char(3) not null,
    hora_inicio time not null,
    hora_final time not null,
    descripcion text default null,
    id_grupo char(6) not null,
    primary key (id_horario)
);
go

--Creation of the table 'profesor'
--Creacion de la tabla 'profesor'
create table profesor (
    cod_profesor smallint not null,
    nombre varchar(20) not null,
    apellido1 varchar(20) not null,
    apellido2 varchar(20) not null,
    tipo_contratacion varchar(20) not null,
    email varchar(40) unique not null,
    direccion text not null,
    telefono varchar(15) unique not null,
    primary key(cod_profesor)
);
go

--Creation of the table 'aula'
--Creacion de la tabla 'aula'
create table aula (
    cod_aula char(8) not null,
    ubicacion varchar(50) not null,
    descripcion text default null,
    max_capacidad tinyint not null,
    primary key(cod_aula)
);
go

/*
=================================================
  Data insertion
  Insercion de datos
=================================================
*/

--For the insertion of data, AI was used for the generation of them
--Para la inserción de datos, se utilizo IA para la generación de estos mismos

--Insertion of data for the table 'estudiante'
--Insercion de los datos para la tabla 'estudiante'
insert into estudiante 
(num_carne, nombre, apellido1, apellido2, carrera, email, direccion, telefono)
values
(20160001, 'Ana', 'Rodriguez', 'Mora', 'Administración de empresas', 'ana.rodriguez@gmail.com', 'Alajuela, Costa Rica', '88881111'),
(20160002, 'Carlos', 'Jimenez', 'Vargas', 'Comercio exterior', 'carlos.jimenez@gmail.com', 'Heredia, Costa Rica', '88882222'),
(20200003, 'Maria', 'Gonzalez', 'Rojas', 'Ingenieria en computacion', 'maria.gonzalez@gmail.com', 'San Jose, Costa Rica', '88883333'),
(20210004, 'Daniel', 'Castro', 'Sanchez', 'Turismo y ambiente', 'daniel.castro@gmail.com', 'Puntarenas, Costa Rica', '67124589'),
(20230005, 'Sofia', 'Ramirez', 'Mendez', 'Biologia', 'sofia.ramirez@gmail.com', 'Alajuela, Costa Rica', '84219376'),
(20220006, 'Luis', 'Hernandez', 'Solano', 'Enseñanza primaria', 'luis.hernandez@gmail.com', 'San Jose, Costa Rica', '88886666'),
(20210007, 'Valeria', 'Molina', 'Perez', 'Ingenieria industrial', 'valeria.molina@gmail.com', 'Heredia, Costa Rica', '88887777'),
(20200008, 'Andres', 'Vega', 'Chaves', 'Diseño grafico', 'andres.vega@gmail.com', 'Puntarenas, Costa Rica', '88888888'),
(20230009, 'Laura', 'Soto', 'Fernandez', 'Artes', 'laura.soto@gmail.com', 'Cartago, Costa Rica', '88889999'),
(20230010, 'Diego', 'Alvarado', 'Campos', 'Ingenieria electronica', 'diego.alvarado@gmail.com', 'Limon, Costa Rica', '73568124'),
(20240011, 'Katarina', 'Espinoza', 'Mora', 'Administración de empresas', 'katarina.espinoza@gmail.com', 'Cartago, Costa Rica', '12358321'),
(20240012, 'Carlos', 'Matarrita', 'Venegas', 'Comercio exterior', 'carlos.matarrita@gmail.com', 'Alajuela, Costa Rica', '93850102'),
(20220013, 'Ashley', 'Gonzalez', 'Sanchez', 'Ingenieria en computacion', 'ashley.gonzalez@gmail.com', 'San Jose, Costa Rica', '45774332'),
(20210014, 'Daniel', 'Guzman', 'Chacon', 'Turismo y ambiente', 'daniel.guzman@gmail.com', 'Guanacaste, Costa Rica', '91826453'),
(20200015, 'Lucia', 'Ramirez', 'Castillo', 'Biologia', 'lucia.ramirez@gmail.com', 'Guanacaste, Costa Rica', '76453091'),
(20230016, 'Luis', 'Campos', 'Verdes', 'Enseñanza primaria', 'luis.campos@gmail.com', 'Cartago, Costa Rica', '21346632'),
(20220017, 'Valeria', 'Zuñiga', 'Perez', 'Ingenieria industrial', 'valeria.zuñiga@gmail.com', 'San Jose, Costa Rica', '83946685'),
(20200018, 'Andres', 'Montenegro', 'Esquivel', 'Diseño grafico', 'andres.montenegro@gmail.com', 'Alajuela, Costa Rica', '12345633'),
(20200019, 'Laura', 'Maromoto', 'Fernandez', 'Ingenieria electronica', 'laura.maromoto@gmail.com', 'Cartago, Costa Rica', '34859622'),
(20210020, 'Diego', 'Matarrita', 'Campos', 'Artes', 'diego.matarrita@gmail.com', 'Limon, Costa Rica', '56334678'),
(20160021, 'Ana', 'Gutierrez', 'Mora', 'Administración de empresas', 'ana.gutierrez@gmail.com', 'San Jose, Costa Rica', '82651940'),
(20160022, 'Marshall', 'Jimenez', 'Vargas', 'Comercio exterior', 'marshall.jimenez@gmail.com', 'Heredia, Costa Rica', '65423817'),
(20200023, 'Sonia', 'Gonzalez', 'Rojas', 'Ingenieria en computacion', 'sonia.gonzalez@gmail.com', 'San Jose, Costa Rica', '48590233'),
(20210024, 'Andrey', 'Castro', 'Sanchez', 'Turismo y ambiente', 'andrey.castro@gmail.com', 'Puntarenas, Costa Rica', '65335677'),
(20230025, 'Sofia', 'Figueroa', 'Mendez', 'Biologia', 'sofia.figueroa@gmail.com', 'Limon, Costa Rica', '74961825'),
(20220026, 'Luis', 'Vargas', 'Solano', 'Enseñanza primaria', 'luis.vargas@gmail.com', 'San Jose, Costa Rica', '35643784'),
(20210027, 'Valery', 'Chasco', 'Perez', 'Ingenieria industrial', 'valery.chasco@gmail.com', 'Cartago, Costa Rica', '73595737'),
(20200028, 'Andrew', 'Sandoval', 'Chaves', 'Diseño grafico', 'andrew.sandoval@gmail.com', 'Limon, Costa Rica', '36485738'),
(20230029, 'Natasha', 'Soto', 'Fernandez', 'Artes', 'natasha.soto@gmail.com', 'Guanacaste, Costa Rica', '94859663'),
(20230030, 'Stephanie', 'Alpino', 'Campos', 'Ingenieria electronica', 'stephanie.alpino@gmail.com', 'Alajuela, Costa Rica', '40968302'),
(20240031, 'Karima', 'Gutierez', 'Mora', 'Administración de empresas', 'karima.gutierrez@gmail.com', 'Cartago, Costa Rica', '94052834'),
(20240032, 'Carlos', 'Cruz', 'Bustos', 'Comercio exterior', 'carlos.cruz@gmail.com', 'Limon, Costa Rica', '93324566'),
(20220033, 'Ashley', 'Montero', 'Sanchez', 'Ingenieria en computacion', 'ashley.montero@gmail.com', 'Cartago, Costa Rica', '24267775'),
(20210034, 'Daniel', 'Alpizar', 'Marino', 'Turismo y ambiente', 'daniel.alpizar@gmail.com', 'Guanacaste, Costa Rica', '12947578'),
(20200035, 'Lucia de la cruz', 'Trinidad', 'Lopez', 'Biologia', 'lucia.trinidad@gmail.com', 'San Jose, Costa Rica', '53267744'),
(20230036, 'Luis', 'Montes', 'Verdes', 'Enseñanza primaria', 'luis.montes@gmail.com', 'Puntarenas, Costa Rica', '83746567'),
(20220037, 'Margot', 'Rodriguez', 'Sanchez', 'Ingenieria industrial', 'margot.rodriguez@gmail.com', 'Heredia, Costa Rica', '83749678'),
(20200038, 'Andres', 'Delgado', 'Mora', 'Diseño grafico', 'andres.delgado@gmail.com', 'Puntarenas, Costa Rica', '93755622'),
(20200039, 'Ronia', 'Escalante', 'Fernandez', 'Ingenieria electronica', 'ronia.escalante@gmail.com', 'Cartago, Costa Rica', '97375670'),
(20210040, 'Diego', 'Jimenez', 'Villalobos', 'Artes', 'diego.jimenez@gmail.com', 'Limon, Costa Rica', '35656744'),
(20240041, 'Ricardo', 'Montero', 'Perez', 'Derecho', 'ricardo.montero@gmail.com', 'San Jose, Costa Rica', '88880041'),
(20230042, 'Daniela', 'Jimenez', 'Loaiza', 'Derecho', 'daniela.jimenez@gmail.com', 'Alajuela, Costa Rica', '88880042'),
(20220043, 'Gabriel', 'Villalobos', 'Arce', 'Medicina', 'gabriel.villalobos@gmail.com', 'Heredia, Costa Rica', '88880043'),
(20240044, 'Emily', 'Carvajal', 'Mendez', 'Medicina', 'emily.carvajal@gmail.com', 'Cartago, Costa Rica', '88880044'),
(20230045, 'Noelia', 'Sandoval', 'Herrera', 'Enfermeria', 'noelia.sandoval@gmail.com', 'San Jose, Costa Rica', '88880045'),
(20210046, 'Adrian', 'Leiva', 'Campos', 'Enfermeria', 'adrian.leiva@gmail.com', 'Limon, Costa Rica', '88880046'),
(20220047, 'Juliana', 'Alpizar', 'Vega', 'Psicologia', 'juliana.alpizar@gmail.com', 'Heredia, Costa Rica', '88880047'),
(20230048, 'Marco', 'Cespedes', 'Garita', 'Psicologia', 'marco.cespedes@gmail.com', 'Cartago, Costa Rica', '88880048'),
(20240049, 'Isabella', 'Valverde', 'Lopez', 'Contabilidad', 'isabella.valverde@gmail.com', 'Alajuela, Costa Rica', '88880049'),
(20210050, 'Bryan', 'Chinchilla', 'Rojas', 'Contabilidad', 'bryan.chinchilla@gmail.com', 'San Jose, Costa Rica', '88880050'),
(20230051, 'Allison', 'Acuña', 'Mora', 'Ingenieria Civil', 'allison.acuna@gmail.com', 'Cartago, Costa Rica', '88880051'),
(20240052, 'Esteban', 'Hidalgo', 'Ruiz', 'Ingenieria Civil', 'esteban.hidalgo@gmail.com', 'Heredia, Costa Rica', '88880052'),
(20230053, 'Nicole', 'Arce', 'Jimenez', 'Arquitectura', 'nicole.arce@gmail.com', 'San Jose, Costa Rica', '88880053'),
(20220054, 'Samuel', 'Vargas', 'Calderon', 'Arquitectura', 'samuel.vargas@gmail.com', 'Alajuela, Costa Rica', '88880054'),
(20240055, 'Karen', 'Madrigal', 'Soto', 'Economia', 'karen.madrigal@gmail.com', 'Heredia, Costa Rica', '88880055'),
(20230056, 'Oscar', 'Mendez', 'Rojas', 'Economia', 'oscar.mendez@gmail.com', 'Cartago, Costa Rica', '88880056'),
(20210057, 'Daniel', 'Brenes', 'Castro', 'Periodismo', 'daniel.brenes@gmail.com', 'San Jose, Costa Rica', '88880057'),
(20230058, 'Paola', 'Esquivel', 'Navarro', 'Periodismo', 'paola.esquivel@gmail.com', 'Limon, Costa Rica', '88880058'),
(20240059, 'Javier', 'Pacheco', 'Vega', 'Farmacia', 'javier.pacheco@gmail.com', 'Alajuela, Costa Rica', '88880059'),
(20230060, 'Andrea', 'Rojas', 'Campos', 'Farmacia', 'andrea.rojas@gmail.com', 'Heredia, Costa Rica', '88880060'),
(20220061, 'Cristian', 'Sibaja', 'Lopez', 'Medicina Veterinaria', 'cristian.sibaja@gmail.com', 'Cartago, Costa Rica', '88880061'),
(20240062, 'Viviana', 'Mora', 'Quesada', 'Medicina Veterinaria', 'viviana.mora@gmail.com', 'Guanacaste, Costa Rica', '88880062'),
(20230063, 'Alejandro', 'Rios', 'Campos', 'Matematica', 'alejandro.rios@gmail.com', 'San Jose, Costa Rica', '88880063'),
(20240064, 'Monica', 'Villalta', 'Perez', 'Matematica', 'monica.villalta@gmail.com', 'Heredia, Costa Rica', '88880064'),
(20230065, 'Diego', 'Solis', 'Mora', 'Quimica', 'diego.solis@gmail.com', 'Cartago, Costa Rica', '88880065'),
(20240066, 'Gabriela', 'Cordero', 'Alvarado', 'Quimica', 'gabriela.cordero@gmail.com', 'Alajuela, Costa Rica', '88880066'),
(20230067, 'Fernando', 'Gamboa', 'Ruiz', 'Fisica', 'fernando.gamboa@gmail.com', 'Heredia, Costa Rica', '88880067'),
(20240068, 'Lucia', 'Castillo', 'Jimenez', 'Fisica', 'lucia.castillo@gmail.com', 'San Jose, Costa Rica', '88880068'),
(20250069, 'Mauricio', 'Perez', 'Mora', 'Ingenieria Computacion', 'mauricio.perez@gmail.com', 'Alajuela, Costa Rica', '88880069'),
(20250070, 'Fernanda', 'Quesada', 'Mora', 'Ingenieria Computacion', 'fernanda.quesada@gmail.com', 'Heredia, Costa Rica', '88880070');
go

--Insertion of data for the table 'matricula'
--Insercion de los datos para la tabla 'matricula'
insert into matricula
(año, periodo, id_estudiante, id_grupo)
values
(2024,'I Semestre',20160001,'GR0001'),
(2024,'II Semestre',20160001,'GR0001'),
(2025,'I Semestre',20160001,'GR0002'),
(2024,'I Semestre',20160002,'GR0015'),
(2025,'II Semestre',20160002,'GR0016'),
(2024,'I Semestre',20200003,'GR0005'),
(2024,'II Semestre',20200003,'GR0005'),
(2025,'I Semestre',20200003,'GR0006'),
(2026,'I Semestre',20200003,'GR0006'),
(2024,'I Semestre',20210004,'GR0008'),
(2024,'II Semestre',20230005,'GR0009'),
(2025,'I Semestre',20230005,'GR0009'),
(2026,'II Semestre',20230005,'GR0010'),
(2024,'II Cuatrimestre',20220006,'GR0011'),
(2025,'III Cuatrimestre',20220006,'GR0012'),
(2024,'I Semestre',20210007,'GR0013'),
(2024,'II Semestre',20210007,'GR0013'),
(2025,'I Semestre',20210007,'GR0014'),
(2026,'I Semestre',20210007,'GR0014'),
(2024,'I Cuatrimestre',20200008,'GR0015'),
(2024,'II Cuatrimestre',20200008,'GR0015'),
(2024,'III Cuatrimestre',20200008,'GR0016'),
(2025,'I Cuatrimestre',20230009,'GR0017'),
(2024,'II Semestre',20230010,'GR0019'),
(2025,'II Semestre',20230010,'GR0020'),
(2026,'I Semestre',20230010,'GR0020'),
(2025,'I Semestre',20240011,'GR0001'),
(2026,'II Semestre',20240011,'GR0002'),
(2025,'I Semestre',20240012,'GR0003'),
(2025,'II Semestre',20240012,'GR0003'),
(2026,'I Semestre',20240012,'GR0004'),
(2026,'II Semestre',20240012,'GR0004'),
(2024,'II Semestre',20220013,'GR0013'),
(2025,'I Semestre',20220013,'GR0014'),
(2025,'I Semestre',20210014,'GR0007'),
(2024,'I Semestre',20200015,'GR0009'),
(2025,'II Semestre',20200015,'GR0009'),
(2026,'I Semestre',20200015,'GR0010'),
(2025,'I Cuatrimestre',20230016,'GR0011'),
(2026,'II Cuatrimestre',20230016,'GR0012'),
(2024,'II Semestre',20220017,'GR0002'),
(2025,'I Semestre',20220017,'GR0004'),
(2025,'II Semestre',20220017,'GR0007'),
(2026,'I Semestre',20220017,'GR0009'),
(2026,'I Cuatrimestre',20200018,'GR0015'),
(2025,'II Semestre',20200019,'GR0019'),
(2026,'I Semestre',20200019,'GR0020'),
(2024,'III Cuatrimestre',20210020,'GR0017'),
(2025,'II Cuatrimestre',20210020,'GR0018'),
(2026,'I Cuatrimestre',20210020,'GR0018'),
(2025,'I Semestre',20160021,'GR0001'),
(2026,'II Semestre',20160021,'GR0002'),
(2026,'I Semestre',20160022,'GR0003'),
(2024,'I Semestre',20200023,'GR0005'),
(2024,'II Semestre',20200023,'GR0005'),
(2025,'I Semestre',20200023,'GR0006'),
(2026,'I Semestre',20200023,'GR0006'),
(2025,'I Semestre',20210024,'GR0007'),
(2026,'II Semestre',20210024,'GR0007'),
(2024,'II Semestre',20230025,'GR0009'),
(2025,'II Semestre',20230025,'GR0009'),
(2026,'II Semestre',20230025,'GR0010'),
(2026,'I Cuatrimestre',20220026,'GR0011'),
(2025,'II Semestre',20210027,'GR0013'),
(2026,'I Semestre',20210027,'GR0014'),
(2024,'I Cuatrimestre',20200028,'GR0015'),
(2024,'II Cuatrimestre',20200028,'GR0015'),
(2025,'III Cuatrimestre',20200028,'GR0016'),
(2026,'II Semestre',20200028,'GR0016'),
(2025,'I Cuatrimestre',20230029,'GR0017'),
(2026,'II Cuatrimestre',20230029,'GR0018'),
(2026,'I Semestre',20230030,'GR0020'),
(2025,'I Semestre',20240031,'GR0001'),
(2025,'II Semestre',20240031,'GR0001'),
(2026,'I Semestre',20240031,'GR0002'),
(2025,'II Semestre',20240032,'GR0003'),
(2026,'II Semestre',20240032,'GR0004'),
(2024,'II Semestre',20220033,'GR0005'),
(2025,'I Semestre',20220033,'GR0005'),
(2025,'II Semestre',20220033,'GR0006'),
(2026,'I Semestre',20220033,'GR0006'),
(2026,'I Semestre',20210034,'GR0007'),
(2024,'II Semestre',20200035,'GR0009'),
(2025,'I Semestre',20200035,'GR0009'),
(2026,'I Semestre',20200035,'GR0010'),
(2025,'I Cuatrimestre',20230036,'GR0011'),
(2026,'II Cuatrimestre',20230036,'GR0012'),
(2024,'II Semestre',20220037,'GR0013'),
(2025,'I Semestre',20220037,'GR0014'),
(2026,'I Semestre',20220037,'GR0014'),
(2026,'II Cuatrimestre',20200038,'GR0015'),
(2025,'II Semestre',20200039,'GR0019'),
(2026,'I Semestre',20200039,'GR0020'),
(2024,'I Cuatrimestre',20210040,'GR0017'),
(2024,'III Cuatrimestre',20210040,'GR0017'),
(2025,'III Cuatrimestre',20210040,'GR0018'),
(2026,'III Cuatrimestre',20210040,'GR0018'),
(2024,'I Semestre',20160001,'GR0001'),
(2024,'II Semestre',20160001,'GR0002'),
(2025,'I Semestre',20160001,'GR0021'),
(2025,'II Semestre',20160001,'GR0022'),
(2025,'I Semestre',20240011,'GR0001'),
(2025,'II Semestre',20240011,'GR0002'),
(2026,'I Semestre',20240011,'GR0021'),
(2026,'II Semestre',20240011,'GR0022'),
(2025,'I Semestre',20160021,'GR0001'),
(2025,'II Semestre',20160021,'GR0002'),
(2026,'I Semestre',20160021,'GR0021'),
(2026,'II Semestre',20160021,'GR0022'),
(2025,'I Semestre',20240031,'GR0001'),
(2025,'II Semestre',20240031,'GR0002'),
(2026,'I Semestre',20240031,'GR0021'),
(2026,'II Semestre',20240031,'GR0022'),
(2024,'I Semestre',20160002,'GR0003'),
(2024,'II Semestre',20160002,'GR0004'),
(2025,'I Semestre',20160002,'GR0023'),
(2025,'II Semestre',20160002,'GR0024'),
(2025,'I Semestre',20240012,'GR0003'),
(2025,'II Semestre',20240012,'GR0004'),
(2026,'I Semestre',20240012,'GR0023'),
(2026,'II Semestre',20240012,'GR0024'),
(2025,'I Semestre',20160022,'GR0003'),
(2025,'II Semestre',20160022,'GR0004'),
(2026,'I Semestre',20160022,'GR0023'),
(2026,'II Semestre',20160022,'GR0024'),
(2025,'I Semestre',20240032,'GR0003'),
(2025,'II Semestre',20240032,'GR0004'),
(2026,'I Semestre',20240032,'GR0023'),
(2026,'II Semestre',20240032,'GR0024'),
(2024,'I Semestre',20200003,'GR0005'),
(2024,'II Semestre',20200003,'GR0006'),
(2025,'I Semestre',20200003,'GR0025'),
(2025,'II Semestre',20200003,'GR0026'),
(2026,'I Semestre',20200003,'GR0027'),
(2024,'I Semestre',20220013,'GR0005'),
(2024,'II Semestre',20220013,'GR0006'),
(2025,'I Semestre',20220013,'GR0025'),
(2025,'II Semestre',20220013,'GR0026'),
(2026,'I Semestre',20220013,'GR0027'),
(2024,'I Semestre',20200023,'GR0005'),
(2024,'II Semestre',20200023,'GR0006'),
(2025,'I Semestre',20200023,'GR0025'),
(2025,'II Semestre',20200023,'GR0026'),
(2026,'I Semestre',20200023,'GR0027'),
(2024,'I Semestre',20220033,'GR0005'),
(2024,'II Semestre',20220033,'GR0006'),
(2025,'I Semestre',20220033,'GR0025'),
(2025,'II Semestre',20220033,'GR0026'),
(2026,'I Semestre',20220033,'GR0027'),
(2025,'I Semestre',20250069,'GR0005'),
(2025,'II Semestre',20250069,'GR0006'),
(2026,'I Semestre',20250069,'GR0025'),
(2026,'II Semestre',20250069,'GR0026'),
(2026,'II Semestre',20250069,'GR0027'),
(2025,'I Semestre',20250070,'GR0005'),
(2025,'II Semestre',20250070,'GR0006'),
(2026,'I Semestre',20250070,'GR0025'),
(2026,'II Semestre',20250070,'GR0026'),
(2026,'I Semestre',20250070,'GR0027'),
(2024,'I Semestre',20210004,'GR0007'),
(2024,'II Semestre',20210004,'GR0008'),
(2025,'I Semestre',20210004,'GR0028'),
(2025,'I Semestre',20210014,'GR0007'),
(2025,'II Semestre',20210014,'GR0008'),
(2026,'I Semestre',20210014,'GR0028'),
(2025,'I Semestre',20210024,'GR0007'),
(2025,'II Semestre',20210024,'GR0008'),
(2026,'I Semestre',20210024,'GR0028'),
(2026,'I Semestre',20210034,'GR0007'),
(2026,'II Semestre',20210034,'GR0008'),
(2026,'II Semestre',20210034,'GR0028'),
(2024,'I Semestre',20230005,'GR0009'),
(2024,'II Semestre',20230005,'GR0010'),
(2025,'I Semestre',20230005,'GR0029'),
(2024,'I Semestre',20200015,'GR0009'),
(2025,'I Semestre',20200015,'GR0010'),
(2026,'I Semestre',20200015,'GR0029'),
(2024,'II Semestre',20230025,'GR0009'),
(2025,'II Semestre',20230025,'GR0010'),
(2026,'I Semestre',20230025,'GR0029'),
(2024,'I Semestre',20200035,'GR0009'),
(2025,'I Semestre',20200035,'GR0010'),
(2026,'I Semestre',20200035,'GR0029'),
(2024,'I Cuatrimestre',20220006,'GR0011'),
(2024,'II Cuatrimestre',20220006,'GR0012'),
(2025,'I Cuatrimestre',20220006,'GR0030'),
(2025,'I Cuatrimestre',20230016,'GR0011'),
(2025,'II Cuatrimestre',20230016,'GR0012'),
(2026,'I Cuatrimestre',20230016,'GR0030'),
(2025,'I Cuatrimestre',20220026,'GR0011'),
(2025,'II Cuatrimestre',20220026,'GR0012'),
(2026,'I Cuatrimestre',20220026,'GR0030'),
(2025,'I Cuatrimestre',20230036,'GR0011'),
(2025,'II Cuatrimestre',20230036,'GR0012'),
(2026,'I Cuatrimestre',20230036,'GR0030'),
(2024,'I Semestre',20210007,'GR0013'),
(2024,'II Semestre',20210007,'GR0014'),
(2025,'I Semestre',20210007,'GR0031'),
(2025,'II Semestre',20210007,'GR0032'),
(2024,'I Semestre',20220017,'GR0013'),
(2024,'II Semestre',20220017,'GR0014'),
(2025,'I Semestre',20220017,'GR0031'),
(2025,'II Semestre',20220017,'GR0032'),
(2024,'I Semestre',20210027,'GR0013'),
(2025,'I Semestre',20210027,'GR0014'),
(2026,'I Semestre',20210027,'GR0031'),
(2026,'II Semestre',20210027,'GR0032'),
(2024,'II Semestre',20220037,'GR0013'),
(2025,'I Semestre',20220037,'GR0014'),
(2026,'I Semestre',20220037,'GR0031'),
(2026,'II Semestre',20220037,'GR0032'),
(2024,'I Cuatrimestre',20200008,'GR0015'),
(2024,'II Cuatrimestre',20200008,'GR0016'),
(2025,'I Cuatrimestre',20200008,'GR0033'),
(2024,'I Cuatrimestre',20200018,'GR0015'),
(2025,'I Cuatrimestre',20200018,'GR0016'),
(2026,'I Cuatrimestre',20200018,'GR0033'),
(2024,'II Cuatrimestre',20200028,'GR0015'),
(2025,'II Cuatrimestre',20200028,'GR0016'),
(2026,'I Cuatrimestre',20200028,'GR0033'),
(2024,'I Cuatrimestre',20200038,'GR0015'),
(2025,'II Cuatrimestre',20200038,'GR0016'),
(2026,'II Cuatrimestre',20200038,'GR0033'),
(2024,'I Cuatrimestre',20230009,'GR0017'),
(2025,'I Cuatrimestre',20230009,'GR0018'),
(2026,'I Cuatrimestre',20230009,'GR0034'),
(2024,'III Cuatrimestre',20210020,'GR0017'),
(2025,'I Cuatrimestre',20210020,'GR0018'),
(2026,'I Cuatrimestre',20210020,'GR0034'),
(2025,'I Cuatrimestre',20230029,'GR0017'),
(2026,'I Cuatrimestre',20230029,'GR0018'),
(2026,'III Cuatrimestre',20230029,'GR0034'),
(2024,'I Cuatrimestre',20210040,'GR0017'),
(2025,'I Cuatrimestre',20210040,'GR0018'),
(2026,'I Cuatrimestre',20210040,'GR0034'),
(2024,'I Semestre',20230010,'GR0019'),
(2024,'II Semestre',20230010,'GR0020'),
(2025,'I Semestre',20230010,'GR0035'),
(2024,'II Semestre',20200019,'GR0019'),
(2025,'I Semestre',20200019,'GR0020'),
(2026,'I Semestre',20200019,'GR0035'),
(2025,'II Semestre',20230030,'GR0019'),
(2026,'I Semestre',20230030,'GR0020'),
(2026,'II Semestre',20230030,'GR0035'),
(2025,'II Semestre',20200039,'GR0019'),
(2026,'I Semestre',20200039,'GR0020'),
(2026,'II Semestre',20200039,'GR0035'),
(2024,'I Semestre',20240041,'GR0036'),
(2024,'II Semestre',20240041,'GR0037'),
(2025,'I Semestre',20240041,'GR0038'),
(2024,'I Semestre',20230042,'GR0036'),
(2024,'II Semestre',20230042,'GR0037'),
(2025,'I Semestre',20230042,'GR0038'),
(2024,'I Semestre',20220043,'GR0039'),
(2024,'II Semestre',20220043,'GR0040'),
(2025,'I Semestre',20220043,'GR0041'),
(2024,'I Semestre',20240044,'GR0039'),
(2024,'II Semestre',20240044,'GR0040'),
(2025,'I Semestre',20240044,'GR0041'),
(2024,'I Semestre',20230045,'GR0042'),
(2024,'II Semestre',20230045,'GR0043'),
(2024,'I Semestre',20210046,'GR0042'),
(2024,'II Semestre',20210046,'GR0043'),
(2024,'I Semestre',20220047,'GR0044'),
(2024,'II Semestre',20220047,'GR0045'),
(2025,'I Semestre',20220047,'GR0046'),
(2024,'I Semestre',20230048,'GR0044'),
(2024,'II Semestre',20230048,'GR0045'),
(2025,'I Semestre',20230048,'GR0046'),
(2024,'I Semestre',20240049,'GR0047'),
(2024,'II Semestre',20240049,'GR0048'),
(2025,'I Semestre',20240049,'GR0049'),
(2024,'I Semestre',20210050,'GR0047'),
(2024,'II Semestre',20210050,'GR0048'),
(2025,'I Semestre',20210050,'GR0049'),
(2024,'I Semestre',20230051,'GR0050'),
(2024,'II Semestre',20230051,'GR0051'),
(2025,'I Semestre',20230051,'GR0052'),
(2024,'I Semestre',20240052,'GR0050'),
(2024,'II Semestre',20240052,'GR0051'),
(2025,'I Semestre',20240052,'GR0052'),
(2024,'I Semestre',20230053,'GR0053'),
(2024,'II Semestre',20230053,'GR0054'),
(2025,'I Semestre',20230053,'GR0055'),
(2024,'I Semestre',20220054,'GR0053'),
(2024,'II Semestre',20220054,'GR0054'),
(2025,'I Semestre',20220054,'GR0055'),
(2024,'I Semestre',20240055,'GR0056'),
(2024,'II Semestre',20240055,'GR0057'),
(2025,'I Semestre',20240055,'GR0058'),
(2024,'I Semestre',20230056,'GR0056'),
(2024,'II Semestre',20230056,'GR0057'),
(2025,'I Semestre',20230056,'GR0058'),
(2024,'I Semestre',20210057,'GR0059'),
(2024,'II Semestre',20210057,'GR0060'),
(2024,'I Semestre',20230058,'GR0059'),
(2024,'II Semestre',20230058,'GR0060'),
(2024,'I Semestre',20240059,'GR0061'),
(2024,'II Semestre',20240059,'GR0062'),
(2024,'I Semestre',20230060,'GR0061'),
(2024,'II Semestre',20230060,'GR0062'),
(2024,'I Semestre',20220061,'GR0063'),
(2024,'II Semestre',20220061,'GR0064'),
(2024,'I Semestre',20240062,'GR0063'),
(2024,'II Semestre',20240062,'GR0064'),
(2024,'I Semestre',20230063,'GR0065'),
(2024,'II Semestre',20230063,'GR0066'),
(2025,'I Semestre',20230063,'GR0067'),
(2024,'I Semestre',20240064,'GR0065'),
(2024,'II Semestre',20240064,'GR0066'),
(2025,'I Semestre',20240064,'GR0067'),
(2024,'I Semestre',20230065,'GR0068'),
(2024,'II Semestre',20230065,'GR0069'),
(2024,'I Semestre',20240066,'GR0068'),
(2024,'II Semestre',20240066,'GR0069'),
(2024,'I Semestre',20230067,'GR0070'),
(2024,'II Semestre',20230067,'GR0071'),
(2024,'I Semestre',20240068,'GR0070'),
(2024,'II Semestre',20240068,'GR0071');
go

--Insertion of data for the table 'grupo'
--Insercion de los datos para la tabla 'grupo'
insert into grupo
(cod_grupo, nombre, modalidad, id_profesor, id_curso, id_aula)
values
('GR0001', 'Grupo 01', 'Presencial', 1, 'AD1001', 'Aula103'),
('GR0002', 'Grupo 02', 'Presencial', 2, 'AD1002', 'Aula104'),
('GR0003', 'Grupo 03', 'Presencial', 3, 'CE1001', NULL),
('GR0004', 'Grupo 04', 'Hibrida', 4, 'CE1002', 'Aula101'),
('GR0005', 'Grupo 05', 'Hibrida', 5, 'IC1001', 'Aula109'),
('GR0006', 'Grupo 06', 'Virtual', 6, 'IC1002', NULL),
('GR0007', 'Grupo 07', 'Presencial', 1, 'TA1001', 'Aula102'),
('GR0008', 'Grupo 08', 'Presencial', 2, 'TA1002', 'Aula101'),
('GR0009', 'Grupo 09', 'Virtual', 3, 'BI1001', NULL),
('GR0010', 'Grupo 10', 'Presencial', 4, 'BI1002', 'Aula107'),
('GR0011', 'Grupo 11', 'Presencial', 1, 'EP1001', 'Aula102'),
('GR0012', 'Grupo 12', 'Presencial', 2, 'EP1002', 'Aula104'),
('GR0013', 'Grupo 13', 'Virtual', 3, 'II1001', NULL),
('GR0014', 'Grupo 14', 'Hibrida', 4, 'II1002', 'Aula104'),
('GR0015', 'Grupo 15', 'Presencial', 5, 'DG1001', 'Aula109'),
('GR0016', 'Grupo 16', 'Hibrida', 6, 'DG1002', 'Aula106'),
('GR0017', 'Grupo 17', 'Presencial', 1, 'AR1001', 'Aula108'),
('GR0018', 'Grupo 18', 'Presencial', 2, 'AR1002', 'Aula108'),
('GR0019', 'Grupo 19', 'Virtual', 3, 'IE1001', NULL),
('GR0020', 'Grupo 20', 'Virtual', 4, 'IE1002', NULL),
('GR0021', 'Grupo 21', 'Presencial', 7, 'AD1003', 'Aula111'),
('GR0022', 'Grupo 22', 'Hibrida', 8, 'AD1004', 'Aula112'),
('GR0023', 'Grupo 23', 'Presencial', 9, 'CE1003', 'Aula113'),
('GR0024', 'Grupo 24', 'Virtual', 10, 'CE1004', NULL),
('GR0025', 'Grupo 25', 'Presencial', 11, 'IC1003', 'Aula121'),
('GR0026', 'Grupo 26', 'Hibrida', 12, 'IC1004', 'Aula122'),
('GR0027', 'Grupo 27', 'Presencial', 13, 'IC1005', 'Aula123'),
('GR0028', 'Grupo 28', 'Virtual', 14, 'TA1003', NULL),
('GR0029', 'Grupo 29', 'Presencial', 15, 'BI1003', 'Aula115'),
('GR0030', 'Grupo 30', 'Hibrida', 16, 'EP1003', 'Aula125'),
('GR0031', 'Grupo 31', 'Presencial', 17, 'II1003', 'Aula126'),
('GR0032', 'Grupo 32', 'Virtual', 18, 'II1004', NULL),
('GR0033', 'Grupo 33', 'Presencial', 19, 'DG1003', 'Aula117'),
('GR0034', 'Grupo 34', 'Hibrida', 20, 'AR1003', 'Aula129'),
('GR0035', 'Grupo 35', 'Presencial', 21, 'IE1003', 'Aula112'),
('GR0036', 'Grupo 36', 'Virtual', 22, 'DE1001', NULL),
('GR0037', 'Grupo 37', 'Presencial', 23, 'DE1002', 'Aula133'),
('GR0038', 'Grupo 38', 'Hibrida', 24, 'DE1003', 'Aula133'),
('GR0039', 'Grupo 39', 'Presencial', 25, 'ME1001', 'Aula130'),
('GR0040', 'Grupo 40', 'Presencial', 26, 'ME1002', 'Aula131'),
('GR0041', 'Grupo 41', 'Hibrida', 27, 'ME1003', 'Aula130'),
('GR0042', 'Grupo 42', 'Presencial', 28, 'EN1001', 'Aula132'),
('GR0043', 'Grupo 43', 'Virtual', 29, 'EN1002', NULL),
('GR0044', 'Grupo 44', 'Presencial', 30, 'PS1001', 'Aula124'),
('GR0045', 'Grupo 45', 'Hibrida', 31, 'PS1002', 'Aula124'),
('GR0046', 'Grupo 46', 'Presencial', 32, 'PS1003', 'Aula125'),
('GR0047', 'Grupo 47', 'Virtual', 33, 'CO1001', NULL),
('GR0048', 'Grupo 48', 'Presencial', 34, 'CO1002', 'Aula134'),
('GR0049', 'Grupo 49', 'Hibrida', 35, 'CO1003', 'Aula134'),
('GR0050', 'Grupo 50', 'Presencial', 36, 'CI1001', 'Aula128'),
('GR0051', 'Grupo 51', 'Virtual', 37, 'CI1002', NULL),
('GR0052', 'Grupo 52', 'Presencial', 38, 'CI1003', 'Aula128'),
('GR0053', 'Grupo 53', 'Hibrida', 39, 'AQ1001', 'Aula116'),
('GR0054', 'Grupo 54', 'Presencial', 40, 'AQ1002', 'Aula116'),
('GR0055', 'Grupo 55', 'Virtual', 11, 'AQ1003', NULL),
('GR0056', 'Grupo 56', 'Presencial', 12, 'EC1001', 'Aula138'),
('GR0057', 'Grupo 57', 'Hibrida', 13, 'EC1002', 'Aula139'),
('GR0058', 'Grupo 58', 'Virtual', 14, 'EC1003', NULL),
('GR0059', 'Grupo 59', 'Presencial', 15, 'PE1001', 'Aula118'),
('GR0060', 'Grupo 60', 'Hibrida', 16, 'PE1002', 'Aula118'),
('GR0061', 'Grupo 61', 'Presencial', 17, 'FA1001', 'Aula114'),
('GR0062', 'Grupo 62', 'Virtual', 18, 'FA1002', NULL),
('GR0063', 'Grupo 63', 'Presencial', 19, 'MV1001', 'Aula115'),
('GR0064', 'Grupo 64', 'Hibrida', 20, 'MV1002', 'Aula115'),
('GR0065', 'Grupo 65', 'Presencial', 21, 'MA1001', 'Aula138'),
('GR0066', 'Grupo 66', 'Virtual', 22, 'MA1002', NULL),
('GR0067', 'Grupo 67', 'Presencial', 23, 'MA1003', 'Aula139'),
('GR0068', 'Grupo 68', 'Hibrida', 24, 'QI1001', 'Aula114'),
('GR0069', 'Grupo 69', 'Presencial', 25, 'QI1002', 'Aula114'),
('GR0070', 'Grupo 70', 'Virtual', 26, 'FI1001', NULL),
('GR0071', 'Grupo 71', 'Presencial', 27, 'FI1002', 'Aula113');
go

--Insertion of data for the table 'curso'
--Insercion de los datos para la tabla 'curso'
insert into curso
(id_curso, carrera, nombre, creditos)
values
('AD1001', 'Administración de empresas', 'Principios de Administracion', 3),
('AD1002', 'Administración de empresas', 'Gestion Financiera', 4),
('AD1003', 'Administración de empresas', 'Mercadeo', 3),
('AD1004', 'Administración de empresas', 'Administracion de Recursos Humanos', 4),
('CE1001', 'Comercio Exterior', 'Introduccion al Comercio Exterior', 3),
('CE1002', 'Comercio Exterior', 'Logistica Internacional', 4),
('CE1003', 'Comercio Exterior', 'Legislacion Aduanera', 3),
('CE1004', 'Comercio Exterior', 'Negocios Internacionales', 4),
('IC1001', 'Ingenieria Computacion', 'Programacion I', 4),
('IC1002', 'Ingenieria Computacion', 'Bases de Datos', 4),
('IC1003', 'Ingenieria Computacion', 'Estructuras de Datos', 5),
('IC1004', 'Ingenieria Computacion', 'Ingenieria de Software', 5),
('IC1005', 'Ingenieria Computacion', 'Redes de Computadoras', 4),
('TA1001', 'Turismo y Ambiente', 'Gestion Turistica', 3),
('TA1002', 'Turismo y Ambiente', 'Ecoturismo', 4),
('TA1003', 'Turismo y Ambiente', 'Patrimonio Cultural', 3),
('BI1001', 'Biologia', 'Biologia General', 4),
('BI1002', 'Biologia', 'Ecologia', 4),
('BI1003', 'Biologia', 'Genetica', 5),
('EP1001', 'Enseñanza Primaria', 'Didactica General', 3),
('EP1002', 'Enseñanza Primaria', 'Psicologia Educativa', 4),
('EP1003', 'Enseñanza Primaria', 'Planeamiento Educativo', 3),
('II1001', 'Ingenieria Industrial', 'Investigacion de Operaciones', 4),
('II1002', 'Ingenieria Industrial', 'Control de Calidad', 4),
('II1003', 'Ingenieria Industrial', 'Seguridad Industrial', 3),
('II1004', 'Ingenieria Industrial', 'Gestion de Produccion', 5),
('DG1001', 'Diseño Grafico', 'Diseño Digital', 3),
('DG1002', 'Diseño Grafico', 'Ilustracion Digital', 4),
('DG1003', 'Diseño Grafico', 'Animacion Digital', 5),
('AR1001', 'Artes', 'Historia del Arte', 3),
('AR1002', 'Artes', 'Expresion Artistica', 4),
('AR1003', 'Artes', 'Pintura', 2),
('IE1001', 'Ingenieria Electronica', 'Circuitos Electricos', 4),
('IE1002', 'Ingenieria Electronica', 'Microcontroladores', 4),
('IE1003', 'Ingenieria Electronica', 'Electronica Analogica', 5),
('DE1001', 'Derecho', 'Introduccion al Derecho', 3),
('DE1002', 'Derecho', 'Derecho Constitucional', 4),
('DE1003', 'Derecho', 'Derecho Penal', 5),
('ME1001', 'Medicina', 'Anatomia Humana', 6),
('ME1002', 'Medicina', 'Fisiologia', 6),
('ME1003', 'Medicina', 'Bioquimica Medica', 5),
('EN1001', 'Enfermeria', 'Fundamentos de Enfermeria', 4),
('EN1002', 'Enfermeria', 'Enfermeria Comunitaria', 5),
('PS1001', 'Psicologia', 'Psicologia General', 3),
('PS1002', 'Psicologia', 'Psicologia del Desarrollo', 4),
('PS1003', 'Psicologia', 'Psicologia Social', 4),
('CO1001', 'Contabilidad', 'Contabilidad General', 4),
('CO1002', 'Contabilidad', 'Contabilidad de Costos', 5),
('CO1003', 'Contabilidad', 'Auditoria', 5),
('CI1001', 'Ingenieria Civil', 'Mecanica de Materiales', 5),
('CI1002', 'Ingenieria Civil', 'Topografia', 4),
('CI1003', 'Ingenieria Civil', 'Hidraulica', 5),
('AQ1001', 'Arquitectura', 'Dibujo Arquitectonico', 3),
('AQ1002', 'Arquitectura', 'Diseño Arquitectonico I', 5),
('AQ1003', 'Arquitectura', 'Urbanismo', 4),
('EC1001', 'Economia', 'Microeconomia', 4),
('EC1002', 'Economia', 'Macroeconomia', 4),
('EC1003', 'Economia', 'Econometria', 5),
('PE1001', 'Periodismo', 'Redaccion Periodistica', 3),
('PE1002', 'Periodismo', 'Comunicacion Digital', 4),
('FA1001', 'Farmacia', 'Quimica Farmaceutica', 5),
('FA1002', 'Farmacia', 'Farmacologia', 6),
('MV1001', 'Medicina Veterinaria', 'Anatomia Animal', 5),
('MV1002', 'Medicina Veterinaria', 'Patologia Veterinaria', 6),
('MA1001', 'Matematica', 'Calculo I', 5),
('MA1002', 'Matematica', 'Algebra Lineal', 4),
('MA1003', 'Matematica', 'Estadistica', 4),
('QI1001', 'Quimica', 'Quimica General', 5),
('QI1002', 'Quimica', 'Quimica Organica', 6),
('FI1001', 'Fisica', 'Fisica General I', 5),
('FI1002', 'Fisica', 'Laboratorio de Fisica', 2);
go


--Insertion of data for the table 'horario'
--Insercion de los datos para la tabla 'horario'
insert into horario
(dia, hora_inicio, hora_final, descripcion, id_grupo)
values
('Lun','08:00','10:00','Clase teórica de administración','GR0001'),
('Mie','08:00','10:00',null,'GR0001'),
('Mar','10:00','12:00','Fundamentos de gestión financiera','GR0002'),
('Jue','10:00','12:00','Resolución de casos financieros','GR0002'),
('Lun','13:00','15:00','Introducción al comercio internacional','GR0003'),
('Mie','13:00','15:00','Normativa y tratados comerciales','GR0003'),
('Mar','08:00','10:00','Gestión logística internacional','GR0004'),
('Vie','08:00','10:00','Simulación de operaciones logísticas','GR0004'),
('Lun','15:00','17:00','Fundamentos de programación','GR0005'),
('Mie','15:00','17:00','Laboratorio de programación','GR0005'),
('Vie','15:00','16:00','Práctica supervisada','GR0005'),
('Mar','18:00','20:00','Modelado de bases de datos','GR0006'),
('Jue','18:00','20:00','Laboratorio de SQL','GR0006'),
('Lun','09:00','11:00','Administración de servicios turísticos','GR0007'),
('Mie','09:00','11:00','Estudio de destinos turísticos','GR0007'),
('Mar','14:00','16:00','Turismo sostenible','GR0008'),
('Jue','14:00','16:00','Planificación de proyectos ecoturísticos','GR0008'),
('Lun','17:00','19:00','Fundamentos de biología','GR0009'),
('Mie','17:00','19:00','Práctica de laboratorio','GR0009'),
('Sab','08:00','11:00','Ecología de ecosistemas','GR0010'),
('Lun','10:00','12:00','Estrategias didácticas','GR0011'),
('Mie','10:00','12:00','Diseño de actividades educativas','GR0011'),
('Mar','13:00','15:00',null,'GR0012'),
('Jue','13:00','15:00','Desarrollo cognitivo','GR0012'),
('Lun','18:00','20:00','Modelos matemáticos','GR0013'),
('Mie','18:00','20:00','Resolución de problemas','GR0013'),
('Mar','08:00','10:00',null,'GR0014'),
('Vie','08:00','10:00','Control estadístico de procesos','GR0014'),
('Lun','14:00','16:00','Diseño gráfico digital','GR0015'),
('Mie','14:00','16:00','Laboratorio de Adobe Illustrator','GR0015'),
('Mar','16:00','18:00','Técnicas de ilustración','GR0016'),
('Jue','16:00','18:00','Proyecto de ilustración digital','GR0016'),
('Lun','11:00','13:00','Historia del arte universal','GR0017'),
('Mie','11:00','13:00','Análisis de obras artísticas','GR0017'),
('Mar','09:00','11:00','Técnicas de expresión artística','GR0018'),
('Jue','09:00','11:00','Taller creativo','GR0018'),
('Lun','19:00','21:00','Análisis de circuitos','GR0019'),
('Mie','19:00','21:00','Laboratorio de electrónica','GR0019'),
('Mar','19:00','21:00','Programación de microcontroladores','GR0020'),
('Jue','19:00','21:00','Laboratorio con microcontroladores','GR0020'),
('Lun','08:00','10:00','Mercadeo estratégico','GR0021'),
('Mie','08:00','10:00',null,'GR0021'),
('Mar','10:00','12:00','Gestión del talento humano','GR0022'),
('Jue','10:00','12:00','Casos de recursos humanos','GR0022'),
('Lun','13:00','15:00',null,'GR0023'),
('Mie','13:00','15:00','Normativa internacional','GR0023'),
('Mar','15:00','17:00','Negocios internacionales','GR0024'),
('Vie','15:00','17:00','Simulación de exportaciones','GR0024'),
('Lun','08:00','11:00',null,'GR0025'),
('Mie','08:00','11:00','Laboratorio de estructuras','GR0025'),
('Mar','18:00','20:00',null,'GR0026'),
('Jue','18:00','20:00','Proyecto de software','GR0026'),
('Vie','13:00','16:00','Redes de computadoras','GR0027'),
('Sab','09:00','11:00','Laboratorio de redes','GR0027'),
('Lun','09:00','11:00','Patrimonio cultural','GR0028'),
('Mie','09:00','11:00','Gestión del patrimonio','GR0028'),
('Mar','14:00','17:00','Genética','GR0029'),
('Jue','14:00','17:00','Laboratorio de genética','GR0029'),
('Lun','10:00','12:00',null,'GR0030'),
('Mie','10:00','12:00','Diseño curricular','GR0030'),
('Mar','08:00','10:00','Seguridad industrial','GR0031'),
('Vie','08:00','10:00','Prevención de riesgos','GR0031'),
('Lun','18:00','20:00','Gestión de producción','GR0032'),
('Mie','18:00','20:00','Optimización de procesos','GR0032'),
('Mar','14:00','16:00','Animación digital','GR0033'),
('Jue','14:00','16:00','Laboratorio de animación','GR0033'),
('Lun','11:00','13:00',null,'GR0034'),
('Mie','11:00','13:00','Taller de pintura','GR0034'),
('Mar','19:00','21:00',null,'GR0035'),
('Jue','19:00','21:00','Laboratorio de electrónica analógica','GR0035'),
('Lun','17:00','19:00','Introducción al derecho','GR0036'),
('Mie','17:00','19:00',null,'GR0036'),
('Mar','17:00','19:00','Derecho constitucional','GR0037'),
('Jue','17:00','19:00','Análisis constitucional','GR0037'),
('Vie','17:00','20:00','Derecho penal','GR0038'),
('Sab','08:00','10:00','Casos de derecho penal','GR0038'),
('Lun','07:00','10:00','Anatomía humana','GR0039'),
('Mie','07:00','10:00','Laboratorio de anatomía','GR0039'),
('Mar','07:00','10:00','Fisiología','GR0040'),
('Jue','07:00','10:00','Práctica de fisiología','GR0040'),
('Vie','07:00','10:00',null,'GR0041'),
('Sab','08:00','10:00','Laboratorio de bioquímica','GR0041'),
('Lun','13:00','15:00','Fundamentos de enfermería','GR0042'),
('Mie','13:00','15:00','Práctica clínica básica','GR0042'),
('Mar','13:00','15:00',null,'GR0043'),
('Jue','13:00','15:00','Atención primaria en salud','GR0043'),
('Lun','15:00','17:00','Psicología general','GR0044'),
('Mie','15:00','17:00',null,'GR0044'),
('Mar','15:00','17:00','Psicología del desarrollo','GR0045'),
('Jue','15:00','17:00','Estudios del desarrollo humano','GR0045'),
('Vie','15:00','17:00','Psicología social','GR0046'),
('Sab','09:00','11:00',null,'GR0046'),
('Lun','18:00','20:00','Contabilidad general','GR0047'),
('Mie','18:00','20:00','Registro contable','GR0047'),
('Mar','18:00','20:00','Contabilidad de costos','GR0048'),
('Jue','18:00','20:00','Costeo empresarial','GR0048'),
('Vie','18:00','20:00','Auditoría','GR0049'),
('Sab','10:00','12:00',null,'GR0049'),
('Lun','08:00','11:00',null,'GR0050'),
('Mie','08:00','11:00','Laboratorio de materiales','GR0050'),
('Mar','08:00','10:00','Topografía','GR0051'),
('Jue','08:00','10:00',null,'GR0051'),
('Vie','08:00','11:00','Hidráulica','GR0052'),
('Sab','08:00','10:00','Laboratorio de hidráulica','GR0052'),
('Lun','10:00','12:00','Dibujo arquitectónico','GR0053'),
('Mie','10:00','12:00','Taller de dibujo','GR0053'),
('Mar','10:00','13:00','Diseño arquitectónico I','GR0054'),
('Jue','10:00','13:00',null,'GR0054'),
('Vie','10:00','12:00','Urbanismo','GR0055'),
('Sab','10:00','12:00','Planificación urbana','GR0055'),
('Lun','13:00','15:00','Microeconomía','GR0056'),
('Mie','13:00','15:00','Mercados competitivos','GR0056'),
('Mar','13:00','15:00','Macroeconomía','GR0057'),
('Jue','13:00','15:00',null,'GR0057'),
('Vie','13:00','16:00','Econometría','GR0058'),
('Sab','09:00','11:00','Modelos econométricos','GR0058'),
('Lun','16:00','18:00','Redacción periodística','GR0059'),
('Mie','16:00','18:00','Taller de redacción','GR0059'),
('Mar','16:00','18:00','Comunicación digital','GR0060'),
('Jue','16:00','18:00','Producción multimedia','GR0060'),
('Lun','07:00','10:00',null,'GR0061'),
('Mie','07:00','10:00','Laboratorio farmacéutico','GR0061'),
('Mar','07:00','10:00',null,'GR0062'),
('Jue','07:00','10:00','Práctica farmacológica','GR0062'),
('Lun','14:00','17:00','Anatomía animal','GR0063'),
('Mie','14:00','17:00','Laboratorio veterinario','GR0063'),
('Mar','14:00','17:00','Patología veterinaria','GR0064'),
('Jue','14:00','17:00',null,'GR0064'),
('Lun','08:00','10:00','Cálculo I','GR0065'),
('Mie','08:00','10:00','Resolución de ejercicios','GR0065'),
('Mar','08:00','10:00',null,'GR0066'),
('Jue','08:00','10:00','Matrices y vectores','GR0066'),
('Vie','08:00','10:00','Estadística','GR0067'),
('Sab','08:00','10:00','Laboratorio estadístico','GR0067'),
('Lun','17:00','20:00','Química general','GR0068'),
('Mie','17:00','20:00',null,'GR0068'),
('Mar','17:00','20:00','Química orgánica','GR0069'),
('Jue','17:00','20:00','Laboratorio de química orgánica','GR0069'),
('Lun','19:00','21:00','Física general I','GR0070'),
('Mie','19:00','21:00','Resolución de problemas de física','GR0070'),
('Mar','19:00','21:00',null,'GR0071'),
('Jue','19:00','21:00',null,'GR0071');
go

--Insertion of data for the table 'profesor'
--Insercion de los datos para la tabla 'profesor'
insert into profesor
(cod_profesor, nombre, apellido1, apellido2, tipo_contratacion, email, direccion, telefono)
values
(1, 'Juan', 'Rodriguez', 'Mora', 'Tiempo completo', 'juan.rodriguez@universidad.cr', 'Alajuela, Costa Rica', '88001234'),
(2, 'Maria', 'Gonzalez', 'Vargas', 'Tiempo completo', 'maria.gonzalez@universidad.cr', 'Heredia, Costa Rica', '88005678'),
(3, 'Carlos', 'Ramirez', 'Soto', 'Medio tiempo', 'carlos.ramirez@universidad.cr', 'San Jose, Costa Rica', '88102345'),
(4, 'Laura', 'Mendez', 'Castro', 'Interino', 'laura.mendez@universidad.cr', 'Cartago, Costa Rica', '88106789'),
(5, 'Diego', 'Hernandez', 'Vega', 'Tiempo completo', 'diego.hernandez@universidad.cr', 'Alajuela, Costa Rica', '88203456'),
(6, 'Sofia', 'Vargas', 'Lopez', 'Medio tiempo', 'sofia.vargas@universidad.cr', 'San Jose, Costa Rica', '88207890'),
(7, 'Andres', 'Jimenez', 'Rojas', 'Tiempo completo', 'andres.jimenez@universidad.cr', 'Puntarenas, Costa Rica', '88304567'),
(8, 'Patricia', 'Chaves', 'Solano', 'Interino', 'patricia.chaves@universidad.cr', 'Guanacaste, Costa Rica', '88308901'),
(9, 'Fernando', 'Morales', 'Quesada', 'Tiempo completo', 'fernando.morales@universidad.cr', 'Limon, Costa Rica', '88405678'),
(10, 'Daniela', 'Alvarado', 'Campos', 'Medio tiempo', 'daniela.alvarado@universidad.cr', 'Heredia, Costa Rica', '88409012'),
(11, 'Ricardo', 'Montero', 'Perez', 'Tiempo completo', 'ricardo.montero@universidad.cr', 'San Jose, Costa Rica', '88501111'),
(12, 'Paula', 'Araya', 'Lopez', 'Interino', 'paula.araya@universidad.cr', 'Cartago, Costa Rica', '88502222'),
(13, 'Gabriel', 'Villalobos', 'Arce', 'Tiempo completo', 'gabriel.villalobos@universidad.cr', 'Heredia, Costa Rica', '88503333'),
(14, 'Emily', 'Carvajal', 'Mendez', 'Medio tiempo', 'emily.carvajal@universidad.cr', 'Alajuela, Costa Rica', '88504444'),
(15, 'Noelia', 'Sandoval', 'Herrera', 'Tiempo completo', 'noelia.sandoval@universidad.cr', 'Limon, Costa Rica', '88505555'),
(16, 'Adrian', 'Leiva', 'Campos', 'Interino', 'adrian.leiva@universidad.cr', 'Puntarenas, Costa Rica', '88506666'),
(17, 'Juliana', 'Alpizar', 'Vega', 'Tiempo completo', 'juliana.alpizar@universidad.cr', 'Guanacaste, Costa Rica', '88507777'),
(18, 'Marco', 'Cespedes', 'Garita', 'Medio tiempo', 'marco.cespedes@universidad.cr', 'Cartago, Costa Rica', '88508888'),
(19, 'Isabella', 'Valverde', 'Lopez', 'Tiempo completo', 'isabella.valverde@universidad.cr', 'San Jose, Costa Rica', '88509999'),
(20, 'Bryan', 'Chinchilla', 'Rojas', 'Interino', 'bryan.chinchilla@universidad.cr', 'Heredia, Costa Rica', '88601111'),
(21, 'Allison', 'Acuña', 'Mora', 'Tiempo completo', 'allison.acuna@universidad.cr', 'Alajuela, Costa Rica', '88602222'),
(22, 'Esteban', 'Hidalgo', 'Ruiz', 'Tiempo completo', 'esteban.hidalgo@universidad.cr', 'Cartago, Costa Rica', '88603333'),
(23, 'Nicole', 'Arce', 'Jimenez', 'Medio tiempo', 'nicole.arce@universidad.cr', 'San Jose, Costa Rica', '88604444'),
(24, 'Samuel', 'Vargas', 'Calderon', 'Interino', 'samuel.vargas@universidad.cr', 'Limon, Costa Rica', '88605555'),
(25, 'Karen', 'Madrigal', 'Soto', 'Tiempo completo', 'karen.madrigal@universidad.cr', 'Heredia, Costa Rica', '88606666'),
(26, 'Oscar', 'Mendez', 'Rojas', 'Medio tiempo', 'oscar.mendez@universidad.cr', 'Puntarenas, Costa Rica', '88607777'),
(27, 'Paola', 'Esquivel', 'Navarro', 'Tiempo completo', 'paola.esquivel@universidad.cr', 'Guanacaste, Costa Rica', '88608888'),
(28, 'Javier', 'Pacheco', 'Vega', 'Interino', 'javier.pacheco@universidad.cr', 'Alajuela, Costa Rica', '88609999'),
(29, 'Andrea', 'Rojas', 'Campos', 'Tiempo completo', 'andrea.rojas@universidad.cr', 'Cartago, Costa Rica', '88701111'),
(30, 'Cristian', 'Sibaja', 'Lopez', 'Medio tiempo', 'cristian.sibaja@universidad.cr', 'San Jose, Costa Rica', '88702222'),
(31, 'Viviana', 'Mora', 'Quesada', 'Tiempo completo', 'viviana.mora@universidad.cr', 'Heredia, Costa Rica', '88703333'),
(32, 'Alejandro', 'Rios', 'Campos', 'Interino', 'alejandro.rios@universidad.cr', 'Limon, Costa Rica', '88704444'),
(33, 'Monica', 'Villalta', 'Perez', 'Tiempo completo', 'monica.villalta@universidad.cr', 'Cartago, Costa Rica', '88705555'),
(34, 'Diego', 'Solis', 'Mora', 'Medio tiempo', 'diego.solis@universidad.cr', 'Alajuela, Costa Rica', '88706666'),
(35, 'Gabriela', 'Cordero', 'Alvarado', 'Tiempo completo', 'gabriela.cordero@universidad.cr', 'Heredia, Costa Rica', '88707777'),
(36, 'Fernando', 'Gamboa', 'Ruiz', 'Interino', 'fernando.gamboa@universidad.cr', 'San Jose, Costa Rica', '88708888'),
(37, 'Lucia', 'Castillo', 'Jimenez', 'Tiempo completo', 'lucia.castillo@universidad.cr', 'Puntarenas, Costa Rica', '88709999'),
(38, 'Mauricio', 'Perez', 'Mora', 'Medio tiempo', 'mauricio.perez@universidad.cr', 'Cartago, Costa Rica', '88801111'),
(39, 'Fernanda', 'Quesada', 'Mora', 'Tiempo completo', 'fernanda.quesada@universidad.cr', 'Alajuela, Costa Rica', '88802222'),
(40, 'Kevin', 'Rojas', 'Vargas', 'Interino', 'kevin.rojas@universidad.cr', 'Guanacaste, Costa Rica', '88803333');
go

--Insertion of data for the table 'aula'
--Insercion de los datos para la tabla 'aula'
insert into aula
(cod_aula, ubicacion, descripcion, max_capacidad)
values
('Aula101', 'Edificio A, Primer piso', 'Aula equipada con proyector y aire acondicionado', 30),
('Aula102', 'Edificio A, Primer piso', 'Aula equipada con proyector y aire acondicionado', 35),
('Aula103', 'Edificio A, Segundo piso', 'Aula equipada con proyector y aire acondicionado', 25),
('Aula104', 'Edificio B, Primer piso', 'Aula para cursos teóricos', 40),
('Aula105', 'Edificio B, Segundo piso', 'Laboratorio de redes y telecomunicaciones', 30),
('Aula106', 'Edificio C, Primer piso', 'Aula multimedia para clases híbridas', 35),
('Aula107', 'Edificio C, Segundo piso', 'Laboratorio para experimentacion', 28),
('Aula108', 'Edificio D, Primer piso', 'Aula destinada a proyectos y talleres', 45),
('Aula109', 'Edificio D, Segundo piso', 'Laboratorio de computadoras', 24),
('Aula110', 'Edificio E, Primer piso', 'Aula de uso general para conferencias', 60),
('Aula111', 'Edificio E, Segundo piso', 'Laboratorio de programación', 32),
('Aula112', 'Edificio F, Primer piso', 'Laboratorio de electrónica', 20),
('Aula113', 'Edificio F, Segundo piso', 'Laboratorio de física', 24),
('Aula114', 'Edificio G, Primer piso', 'Laboratorio de química', 26),
('Aula115', 'Edificio G, Segundo piso', 'Laboratorio de biología', 22),
('Aula116', 'Edificio H, Primer piso', 'Sala de dibujo técnico', 30),
('Aula117', 'Edificio H, Segundo piso', 'Estudio de diseño gráfico', 25),
('Aula118', 'Edificio I, Primer piso', 'Sala de videoconferencias', 18),
('Aula119', 'Edificio I, Segundo piso', 'Laboratorio de idiomas', 30),
('Aula120', 'Edificio J, Primer piso', 'Sala de reuniones académicas', 16),
('Aula121', 'Edificio J, Segundo piso', 'Laboratorio de bases de datos', 28),
('Aula122', 'Edificio K, Primer piso', 'Laboratorio de inteligencia artificial', 25),
('Aula123', 'Edificio K, Segundo piso', 'Laboratorio de robótica', 20),
('Aula124', 'Edificio L, Primer piso', 'Sala para seminarios', 50),
('Aula125', 'Edificio L, Segundo piso', 'Sala para tutorías', 15),
('Aula126', 'Edificio M, Primer piso', 'Aula para posgrado', 22),
('Aula127', 'Edificio M, Segundo piso', 'Laboratorio de investigación', 18),
('Aula128', 'Edificio N, Primer piso', 'Taller de arquitectura', 35),
('Aula129', 'Edificio N, Segundo piso', 'Taller de artes plásticas', 28),
('Aula130', 'Edificio O, Primer piso', 'Sala de simulación clínica', 20),
('Aula131', 'Edificio O, Segundo piso', 'Consultorio de prácticas médicas', 12),
('Aula132', 'Edificio P, Primer piso', 'Laboratorio de enfermería', 24),
('Aula133', 'Edificio P, Segundo piso', 'Sala de juicios simulados', 35),
('Aula134', 'Edificio Q, Primer piso', 'Laboratorio de contabilidad', 30),
('Aula135', 'Edificio Q, Segundo piso', 'Centro de emprendimiento', 40),
('Aula136', 'Edificio R, Primer piso', 'Laboratorio de turismo', 26),
('Aula137', 'Edificio R, Segundo piso', 'Sala de gastronomía', 20),
('Aula138', 'Edificio S, Primer piso', 'Laboratorio de matemáticas', 30),
('Aula139', 'Edificio S, Segundo piso', 'Laboratorio de estadística', 28),
('Aula140', 'Edificio T, Primer piso', 'Auditorio principal', 200),
('Aula141', 'Edificio T, Segundo piso', 'Auditorio secundario', 120),
('Aula142', 'Edificio U, Primer piso', 'Sala de capacitación docente', 40),
('Aula143', 'Edificio U, Segundo piso', 'Centro de innovación tecnológica', 30),
('Aula144', 'Edificio V, Primer piso', 'Laboratorio de ciberseguridad', 22),
('Aula145', 'Edificio V, Segundo piso', 'Laboratorio de sistemas operativos', 24),
('Aula146', 'Edificio W, Primer piso', 'Laboratorio de desarrollo web', 30),
('Aula147', 'Edificio W, Segundo piso', 'Laboratorio de desarrollo móvil', 28),
('Aula148', 'Edificio X, Primer piso', 'Laboratorio de realidad virtual', 18),
('Aula149', 'Edificio X, Segundo piso', 'Sala de coworking estudiantil', 45),
('Aula150', 'Edificio Y, Primer piso', 'Centro de evaluación académica', 50);
go


/*
=================================================
  Request with the reserved words asked
  Consultas con la palabras reservadas pedidas
=================================================
*/

/*
  Request with 'select'
  Returns 'num_carne', 'nombre' and 'carrera' from 'estudiante'
  
  Consulta con 'select'
  Devuelve 'num_carne', 'nombre' y 'carrera' de 'estudiante'
*/
select num_carne, nombre, carrera 
from estudiante;
go

/*
  Request with 'where'
  Returns 'hora_inicio', 'hora_final' and 'id_grupo' from 
  'horario' where 'dia' is equal to monday
  
  Consulta con 'where'
  Devuelve 'hora_inicio', 'hora_final' y 'id_grupo' de 
  'horario' donde 'dia' es igual a lunes
*/

select hora_inicio, hora_final, id_grupo 
from horario 
where dia='lun';
go

/*
  Request with 'order by'
  Returns 'id_curso', 'nombre' and 'creditos' from 
  'curso' order by 'creditos'
  
  Consulta con 'order by'
  Devuelve 'id_curso', 'nombre' y 'creditos' de 
  'curso' ordenado por 'creditos'
*/

select id_curso, nombre, creditos 
from curso 
order by creditos;
go

/*
  Request with 'distinct'
  Returns the count of diferent 'carrera' from 'curso'
  
  Consulta con 'distinct'
  Devuelve el conteo de diferentes 'carrera' de 'curso'
*/

select count (distinct carrera) as total_carreras_diferentes 
from curso;
go

/*
  Request with 'top'
  Returns the first 5 registers from 'aula' where the 
  'max_capacidad' is greater or equal than 30, and order decreasingly by 
  'max_capacidad'
  
  Consulta con 'top'
  Devuelve los primeros 5 registros de 'aula' donde la
  'max_capacidad' es mayor o igual a 30, y en orden decrcciente por
  'max_capacidad'
*/

select top 5 cod_aula, ubicacion, max_capacidad 
from aula 
where max_capacidad>=30 
order by max_capacidad desc;
go

/*
  Request with 'like'
  Returns 'num_carne', 'nombre', 'apellido1', 'apellido1' and 
  'carrera' from 'estudiante' where 'carrera' start with
  'Inge'
  
  Consulta con 'like'
  Devuelve 'num_carne', 'nombre', 'apellido1', 'apellido1' y 
  'carrera' de 'estudiante' donde 'carrera' empieza con
  'Inge'
*/

select num_carne, nombre, apellido1, apellido1, carrera 
from estudiante 
where carrera like 'Inge%';
go

/*
  Request with 'between'
  Returns 'id_curso', 'nombre' and 'creditos' from 'curso'
  where 'creditos' is between 5 and 7
  
  Consulta con 'between'
  Devuelve 'id_curso', 'nombre' y 'creditos' de 
  'curso' donde 'creditos' esta entre 5 y 7
*/

select id_curso, nombre, creditos 
from curso 
where creditos between 5 and 7;
go

/*
  Request with 'in'
  Returns 'num_carne', 'nombre', 'apellido1' and 'carrera'
  from 'estudiante' where 'carrera' is in the list ('Arte', 
  'Diseño grafico', 'Enseñanza primaria', 'Periodismo')
  
  Consulta con 'in'
  Devuelve 'num_carne', 'nombre', 'apellido1' y 'carrera' de 
  'estudiante' donde 'carrera' esta en la lista ('Arte', 
  'Diseño grafico', 'Enseñanza primaria', 'Periodismo')
*/

select num_carne, nombre, apellido1, carrera 
from estudiante 
where carrera in ('Arte', 'Diseño grafico', 'Enseñanza primaria', 'Periodismo');
go

/*
  Request with 'not'
  Returns 'cod_grupo', 'nombre' and 'modalidad'
  from 'grupo' where 'modalidad' is not 'Hibrida'
  
  Consulta con 'not'
  Devuelve 'cod_grupo', 'nombre', y 'modalidad' de 
  'grupo' donde 'modalidad' no es 'Hibrida'
*/

select cod_grupo, nombre, modalidad 
from grupo 
where not modalidad = 'Hibrida';
go

/*
  Request with 'is null'
  Returns 'cod_grupo', 'nombre' and 'id_aula'
  from 'grupo' where 'id_aula' is null
  
  Consulta con 'is null'
  Devuelve 'cod_grupo', 'nombre', y 'id_aula' de 
  'grupo' donde 'id_aula' es nulo
*/

select cod_grupo, nombre, id_aula 
from grupo 
where id_aula is null;
go

/*
  Request with 'is not null'
  Returns 'id_horario', 'dia' and 'descripcion'
  from 'horario' where 'descripcion' is not null
  
  Consulta con 'is not null'
  Devuelve 'id_horario', 'dia', y 'descripcion' de 
  'horario' donde 'descripcion' no es nulo
*/

select id_horario, dia, descripcion 
from horario 
where descripcion is not null;
go

/*
  Request with 'and'
  Returns 'cod_aula', 'ubicacion' and 'max_capacidad'
  from 'aula' where 'ubicacion' has 'primer' somewhere and
  'max_capacidad' is less or equal to 30
  
  Consulta con 'and'
  Devuelve 'cod_aula', 'ubicacion', y 'max_capacidad' de 
  'aula' donde 'ubicacion' tiene 'primer' en algun lado y
  'max_capacidad' es menor o igual a 30
*/

select cod_aula, ubicacion, max_capacidad 
from aula 
where ubicacion like '%primer%' and max_capacidad <=30;
go

/*
  Request with 'or'
  Returns 'cod_profesor', 'nombre', 'tipo_contratacion' 
  and 'direccion' from 'profesor' where 'tipo_contratacion' 
  is equal to 'Tiempo completo' or 'direccion' has 'San Jose' 
  somewhere
  
  Consulta con 'or'
  Devuelve 'cod_profesor', 'nombre', 'tipo_contratacion' 
  y 'direccion' de 'profesor' donde 'tipo_contratacion' es
  igual a 'Tiempo completo' o 'direccion' tiene 'San Jose' 
  en algun lado
*/

select cod_profesor, nombre, tipo_contratacion, direccion 
from profesor where tipo_contratacion='Tiempo completo' or direccion like '%San Jose%';
go

/*
  Request with 'group by'
  Returns the count of 'año' from 'matricula' group by 'año'
  
  Consulta con 'group by'
  Devuelve el conteo de 'año' de 'matricula' agrupado por 'año'
*/

select año, count(año) as total_matriculados 
from matricula 
group by año;
go

/*
  Request with 'having'
  Returns the sum of 'max_capacidad' from 
  'aula' where the sum of 'max_capacidad' of each group
  is greater than 40
  
  Consulta con 'having'
  Devuelve la suma de 'max_capacidad' por cada 'ubicacion' de
  'aula' donde la suma de 'max_capacidad' de cada grupo 
  sea mayor a 40
*/

select ubicacion, sum(max_capacidad) as total_capacidad 
from aula 
group by ubicacion 
having sum(max_capacidad)>40;
go

/*
  Request with 'count'
  Returns the count of 'periodo' per 'periodo' from 'matricula'
  where 'año' is equal to 2025

  Consulta con 'count'
  Devuelve el conteo de 'periodo' por cada 'periodo' de 'matricula' 
  donde 'año' es igual a 2025
*/

select periodo, count(periodo) as total_matriculas 
from matricula 
where año=2025 
group by periodo;
go

/*
  Request with 'sum'
  Returns the sum of 'creditos' per 'carrera' from 'curso'
  
  Consulta con 'sum'
  Devuelve la suma de 'creditos' por cada 'carrera' de 'curso'
*/

select carrera, sum(creditos) as total_creditos 
from curso group by carrera;
go

/*
  Request with 'avg'
  Returns the average of 'creditos' per 'carrera' from 'curso'
  
  Consulta con 'avg'
  Devuelve el promedio de 'creditos' por cada 'carrera' de 'curso'
*/

select carrera, avg(creditos) as promedio_creditos 
from curso group by carrera;
go

/*
  Request with 'min'
  Returns the minimun of 'creditos' per 'carrera' from 'curso'
  
  Consulta con 'min'
  Devuelve el minimo de 'creditos' por cada 'carrera' de 'curso'
*/

select carrera, min(creditos) as minimo_credito 
from curso 
group by carrera;
go

/*
  Request with 'max'
  Returns the maximum of 'creditos' per 'carrera' from 'curso'
  
  Consulta con 'max'
  Devuelve el maximo de 'creditos' por cada 'carrera' de 'curso'
*/

select carrera, max(creditos) as maximo_credito 
from curso group by carrera;
go

/*
  Request with 'inner join'
  Returns the combination of registers that match on both 
  sides between 'estudiante', 'matricula', 'grupo' and 'curso'
  where 'año' of 'matricula' is equal to 2025, in other words
  returns all 'estudiante' and 'curso' register in the 
  year 2025

  
  Consulta con 'inner join'
  Devuelve la combinacion de registros donde se combina por
  ambos lados entre 'estudiante', 'matricula', 'grupo' y 
  'curso' donde 'año' de 'matricula' es igual a 2025, en otras
  palabras devuelve todos los 'estudiante' y 'curso' registrador
  en el año 2025
*/

select e.num_carne, e.nombre as nombre_estudiante, e.apellido1, e.apellido2, g.id_curso, c.nombre as carrera
from estudiante e 
inner join matricula m
on e.num_carne = m.id_estudiante
inner join grupo g
on m.id_grupo = g.cod_grupo
inner join curso c
on g.id_curso = c.id_curso
where año = 2025

/*
  Request with 'left join'
  Returns the combination of registers that match on the left
  side between 'grupo' and 'aula', in other words
  returns all 'grupo' that has 'aula' and if not it 
  returns null

  
  Consulta con 'left join'
  Devuelve la combinacion de registros donde se combina por
  la izquierda entre 'grupo' y 'aula', en otras palabras 
  devuelve todos los 'grupo' que tienen 'aula' y si no
  devuelve nulo
*/

select g.cod_grupo, g.nombre as grupo, ubicacion, max_capacidad 
from grupo g
left join aula a
on g.id_aula = a.cod_aula

/*
  Request with 'right join'
  Returns the combination of registers that match on the right
  side between 'grupo' and 'profesor', in other words
  returns all 'profesor' that has 'grupo' and if not it 
  returns null

  
  Consulta con 'right join'
  Devuelve la combinacion de registros donde se combina por
  la derecha entre 'grupo' y 'profesor', en otras palabras 
  devuelve todos los 'profesor' que tienen 'grupo' y si no
  devuelve nulo
*/

select g.cod_grupo,g.id_curso, p.cod_profesor, p.nombre, p.apellido1, apellido2 
from grupo g
right join profesor p
on g.id_profesor = p.cod_profesor

/*
  Request with subconsults
  Returns 'id_curso', 'nombre' and 'creditos' from 'curso' 
  where 'creditos' is greater than the average of 'creditos'
  from 'curso'

  
  Consulta con subconsultas
  Devuelve 'id_curso', 'nombre' y 'creditos' de 'curso' 
  donde 'creditos' es mayor que el promedio de 'creditos'
  de 'curso'
*/

select id_curso, nombre, creditos 
from curso 
where creditos > (select avg(creditos) from curso) ;
go

/*
=================================================
  Creation of views
  Creacion de vistas
=================================================
*/


/*
  Creacion of the view 'vista_aulas_ocupadas'
  View to help see which 'carrera' from 'curso' occupies
  which 'aula'

  Creacion de la vista 'vista_aulas_ocupadas'
  Vista para poder ver que 'carrera' de 'curso' ocupa que
  'aula'
*/

create view vista_aulas_ocupadas as
select c.nombre, c.carrera, a.cod_aula, a.ubicacion
from curso c
inner join grupo g
on c.id_curso = g.id_curso
inner join aula a
on g.id_aula = a.cod_aula
;
go

--Example of selection
--Ejemplo de seleccion
select * from vista_aulas_ocupadas;
go

/*
  Creacion of the view 'estudiates_grupo'
  View to help see which 'estudiante' is in each 'grupo'

  Creacion de la vista 'estudiates_grupo'
  Vista para poder ver que 'estudiante' esta en cada 'grupo'
*/

create view estudiates_grupo as
select m.año, e.num_carne, e.nombre, e.apellido1, e.apellido2,g.cod_grupo
from estudiante e
inner join matricula m
on e.num_carne = m.id_estudiante
inner join grupo g
on m.id_grupo = g.cod_grupo;
go

--Example of selection
--Ejemplo de seleccion
select cod_grupo, count(distinct num_carne) as cantidad_estudiantes 
from estudiates_grupo 
where año=2025 
group by cod_grupo;
go

/*
  Creacion of the view 'horario_profesor'
  View to help see which all 'horario' for each 'profesor'

  Creacion de la vista 'horario_profesor'
  Vista para poder ver que todos los 'horario' para cada 'profesor'
*/

create view horario_profesor as 
select p.cod_profesor, p.nombre, p.apellido1, p.apellido2,h.dia, h.hora_inicio, h.hora_final
from profesor p
inner join grupo g
on p.cod_profesor = g.id_profesor
inner join horario h
on g.cod_grupo = h.id_grupo;
go

--Example of selection
--Ejemplo de seleccion
select * from horario_profesor;
go

/*
  Creacion of the view 'estudiantes_curso'
  View to help see which 'curso' every 'estudiante' attends

  Creacion de la vista 'estudiantes_curso'
  Vista para poder ver que 'curso' cada 'estudiante' atiende
*/
create view estudiantes_curso as
select m.año, e.num_carne,e.nombre as nombre_estudiante, e.apellido1, g.cod_grupo, c.id_curso, c.nombre as nombre_curso
from estudiante e
inner join matricula m
on e.num_carne = m.id_estudiante
inner join grupo g
on m.id_grupo = g.cod_grupo
inner join curso c
on g.id_curso = c.id_curso;
go

--Example of selection
--Ejemplo de seleccion
select nombre_curso, count(distinct num_carne) total_estudiantes 
from estudiantes_curso 
where año=2025 
group by nombre_curso;
go


/*
  Creacion of the view 'aulas_profe'
  View to help see which 'aula' every 'profesor' occupies

  Creacion de la vista 'aulas_profe'
  Vista para poder ver que 'aula' cada 'profesor' ocupa
*/
create view aulas_profe as 
select a.cod_aula, g.cod_grupo,p.cod_profesor, p.nombre, p.apellido1,p.apellido2
from aula a
inner join grupo g
on a.cod_aula = g.id_aula
inner join profesor p
on g.id_profesor = p.cod_profesor;
go

--Example of selection
--Ejemplo de seleccion
select cod_profesor, count(*) as total_aulas 
from aulas_profe 
group by cod_profesor;
go

/*
  Creacion of the view 'aula_horario'
  View to help see which 'horario' every 'aula' has assigned

  Creacion de la vista 'aula_horario'
  Vista para poder ver que 'horario' cada 'aula' tiene asignado
*/
create view aula_horario as
select a.cod_aula, g.cod_grupo,h.dia, h.hora_inicio, h.hora_final
from aula a
inner join grupo g
on a.cod_aula = g.id_aula 
inner join horario h
on g.cod_grupo = h.id_grupo;
go

--Example of selection
--Ejemplo de seleccion
select * 
from aula_horario 
where dia='Lun';
go

/*
  Creacion of the view 'aula_horario'
  View to help see which 'horario' every 'estudiante' 
  has assigned

  Creacion de la vista 'aula_horario'
  Vista para poder ver que 'horario' cada 'estudiante' 
  tiene asignado
*/
create view estudiante_horario as
select m.año, e.num_carne, e.nombre, e.apellido1, e.apellido2, g.cod_grupo,h.dia,h.hora_inicio, h.hora_final
from estudiante e
inner join matricula m
on e.num_carne = m.id_estudiante 
inner join grupo g
on m.id_grupo = g.cod_grupo 
inner join horario h
on g.cod_grupo = h.id_grupo;
go

--Example of selection
--Ejemplo de seleccion
select * 
from estudiante_horario 
where num_carne='20160001' and año=2025;
go
