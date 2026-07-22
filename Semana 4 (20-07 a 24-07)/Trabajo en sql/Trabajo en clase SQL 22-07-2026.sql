--Usage of the 'db_jardineria' database
--Uso de la base de dadtos 'db_jardineria'
use db_jardineria
go

------------------------------------

--Nuevas consultas, continuando con lo realizado el trabajo en clase realizado el 22/07/2026
--New requests, continuing with the work in class done on the 22/07/2026

--Base request for obtaining all the data from 'cliente' table
--Consulta base para obtener todos los datos de la tabla 'cliente'
select * from cliente
go

--Request for searching all registers from 'cliente' table that has 'nombre_contacto' diferent that the indicated
--Consulta para poder buscar todos los registros de la tabla 'cliente' que tengan el 'nombre_contacto' diferentes al indicado
select * from cliente where nombre_contacto != 'Jose'
go

--Request for searching all the 'nombre_contacto' from 'cliente' that has 'nombre_cliente' equal to the indicated
--Consulta para buscar todos los 'nombre_contacto' de 'cliente' que tengan el 'nombre_cliente' donde es igual al indicado
select  nombre_contacto from cliente where nombre_cliente='Lasas S.A.'
go

--Request for searching all the 'nombre_contacto' from 'cliente' where 'nombre_contacto' starts with the indicated
--Consulta para buscar todos los 'nombre_contacto' de 'cliente' donde 'nombre_contacto' inicia con lo indicado
--parecido % inicia con ...
select nombre_contacto from cliente where nombre_contacto like 'l%'
go

--Request for searching all the 'nombre_contacto' from 'cliente' where 'nombre_contacto' ends with the indicated
--Consulta para buscar todos los 'nombre_contacto' de 'cliente' donde 'nombre_contacto' termina con lo indicado
--terminaciones termina con...
select nombre_contacto  from cliente where nombre_contacto like '%an'
go

select nombre_contacto, apellido_contacto, telefono from cliente where nombre_contacto like '%ina'
go

--Request for searching all the 'nombre_contacto', 'apellido_contacto' and 'telefono' from 'cliente' where 'nombre_contacto' starts with the indicated
--Consulta para buscar todos los 'nombre_contacto', 'apellido_contacto' y 'telefono' de 'cliente' donde 'nombre_contacto' inicia con lo indicado
select nombre_contacto, apellido_contacto, telefono from cliente where nombre_contacto like 'J%'
go

--Request for searching all the 'nombre_contacto', 'apellido_contacto' and 'telefono' from 'cliente' where 'nombre_contacto' that contains the indicated
--Consulta para buscar todos los 'nombre_contacto', 'apellido_contacto' y 'telefono' de 'cliente' donde 'nombre_contacto' contiene lo indicado
select nombre_contacto, apellido_contacto, telefono from cliente where nombre_contacto like '%b%'
go

--Consultas con limites
--Request with limits

--Request for searching all data from 'cliente' where the 'limite_credito' is greater or equal than the limit indicated
--Consulta para buscar todos los datos de 'cliente' donde 'limite_credito' es mayor o igual que elm limite indicado
select * from cliente where limite_credito >= 30000
go

--Request with logicar operators
--Consultas con operadores logicos

--Request for searching all data from 'cliente' where the 'nombre_contacto' is equal to the value indicated y the 'limite_credito' es greater than the value indicated
--Consulta para buscar todo los datos de 'cliente' donde 'nombre_contacto' es igual al valor indicado y el 'limite_credito' es mayor que el valor indicado
select * from cliente where nombre_contacto='Jose' and limite_credito>10000
go

--Request for searching all data from 'cliente' where the 'limite_credito' es greater than the value indicated and the 'ciudad' is equal to the value indicated
--Consulta para buscar todo los datos de 'cliente' donde el 'limite_credito' es mayor que el valor indicado y la 'ciudad' es igual al valor indicado
select * from cliente where limite_credito >3000 and ciudad = 'Miami'
go

--Request for searching all data from 'cliente' where the 'limite_credito' es greater than the value indicated and the 'ciudad' containts the value indicated
--Consulta para buscar todo los datos de 'cliente' donde el 'limite_credito' es mayor que el valor indicado y la 'ciudad' contiene el valor indicado
select * from cliente where limite_credito >3000 and ciudad like '%lo%'
go

--Request for searching all data from 'cliente' where the 'limite_credito' es greater than the value indicated or the 'ciudad' is equal to the value indicated
--Consulta para buscar todo los datos de 'cliente' donde el 'limite_credito' es mayor que el valor indicado o la 'ciudad' es igual al valor indicado
select * from cliente where limite_credito >3000 or ciudad= 'Miami'
go

--Request for searching 'nombre_cliente', 'linea_direccion2' and 'region' from 'cliente' where the 'linea_direccion2' is null and the 'region' is null
--Consulta para buscar 'nombre_cliente', 'linea_direccion2' and 'region' de 'cliente' donde el 'linea_direccion2' es nulo y la 'region' es nulo
select nombre_cliente, linea_direccion2, region from cliente where linea_direccion2 is null or region is null
go

--Request for searching all data from 'cliente' where the 'ciudad' is not equal to the value indicated
--Consulta para buscar todo los datos de 'cliente' donde el 'ciudad' no es igual al valor indicado
select * from cliente where not ciudad = 'San Francisco'

--Request for searching all data from 'cliente' where the 'ciudad' is between the list of values indicated, 'codigo_empleado_rep_ventas' is between the values indicated and 'nombre_cliente' starts with the value indicated
--Consulta para buscar todo los datos de 'cliente' donde la 'ciudad' esta entre la lista de valores indicados, 'codigo_empleado_rep_ventas' se encuentra entre los valores indicados y 'nombre_cliente' empieza con el valor indicado
select * from cliente where ciudad in ('Miami', 'Madrid') and codigo_empleado_rep_ventas between 5 and 8 and nombre_cliente like 'd%'
