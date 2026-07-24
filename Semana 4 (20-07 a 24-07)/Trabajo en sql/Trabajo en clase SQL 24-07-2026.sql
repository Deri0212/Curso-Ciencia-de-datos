--Selection of the database 'db_jardineria'
--Seleccion de la base de datos 'db_jardineria'
use db_jardineria
go

-------------------------------------------------

--New requests
--Nuevas consultas

--Request with funcion count
--Consulta con la funcion de conteo
select count(*) as total_clientes from cliente
go

select count(limite_credito) as clientes_con_credito from cliente
go

--Request with funcion sum
--Consulta con la funcion de suma
select sum(limite_credito) as total_credito from cliente
go

select sum(codigo_empleado_rep_ventas) as total_codigo_empleado from cliente
go

--Request with funcion average
--Consulta con la funcion de promedio
select avg(limite_credito) as promedio_credito from cliente
go

--Request with funcion minimun
--Consulta con la funcion de minimun
select min(limite_credito) as minimo_credito from cliente
go

--Request with funcion maximo
--Consulta con la funcion de maximo
select max(limite_credito) as maximo_credito from cliente
go

--Request for obtaining the count of clients, the minimun of 'limite_credito', the maximun of 'limite_credito', the average of 'limite_credito' and the sum of 'limite_credito' from 'cliente' table
--Consulta para obtener el conteo de clientes, el minimo de 'limite_credito', el maximo de 'limite_credito', el promedio de 'limite_credito' y la suma de 'limite_credito' de la tabla 'cliente'
select count(*) as total_clientes,min(limite_credito) as minimo ,max(limite_credito) as maximo, avg(limite_credito) as promedio, sum(limite_credito) as total_credito from cliente
go

--Request for obtaining the count of pedidos, the minimun of 'fecha_pedido' and the maximun of 'fecha_pedido' from 'pedido' table
--Consulta para obtener el conteo de pedidos, el minimo de 'fecha_pedido' y el maximo de 'fecha_pedido' de la tabla 'pedido'

select count(*) as total_pedido, min(fecha_pedido) as primer_pedido, max(fecha_pedido) as ultimo_pedido from pedido
go

-------------------------------------------------

--Request with group by
--Consultas con group by

--Request for obtaining the 'codigo_cliente' and the count of pedido from 'pedido' table group by 'codigo_cliente' and showing those that have a count greater than 5
--Consulta para obtener el 'codigo_cliente' y el conteo de pedidos de la tabla 'pedido' agrupado por el 'codigo_cliente' y mostrando aquellos que tengan un conteo mayor a 5
select codigo_cliente ,count(*) as total_pedido_por_cliente from pedido group by codigo_cliente having count(*)>5
go

--Request for obtaining the 'gama' and the average of'precio_venta' from 'producto' table group by 'gama' and showing those that have an average greater than 10
--Consulta para obtener el 'gama' y el promedio de 'precio_venta' de la tabla 'producto' agrupado por el 'gama' y mostrando aquellos que tengan un promedio mayor a 10
select gama, avg(precio_venta) as promedio_precio from producto group by gama having avg(precio_venta)>10;
go

--Request for obtaining the 'codigo_cliente' and the sum of 'total' from 'pago' table group by 'codigo_cliente' and showing those that have a sum greater than 8000
--Consulta para obtener el 'codigo_cliente' y la suma de 'total' de la tabla 'pago' agrupado por el 'codigo_cliente' y mostrando aquellos que tengan una suma mayor a 8000
select codigo_cliente, sum(total) as total_pago from pago group by codigo_cliente having sum(total) >8000;
go

--Request for obtaining the 'codigo_oficina' and the count of employees from 'empleado' table group by 'codigo_oficina' and showing those that have a count greater than 3
--Consulta para obtener el 'codigo_oficina' y el conteo de empleados de la tabla 'empleado' agrupado por el 'codigo_oficina' y mostrando aquellos que tengan un conteo mayor a 3
select codigo_oficina, count(*) as cantidad_empleado from empleado group by codigo_oficina having count(*) >3;
go

--Request for obtaining the 'codigo_pedido' and the sum of 'cantidad' from 'detalle_pedido' table group by 'codigo_pedido' and showing those that have a sum greater than 100
--Consulta para obtener el 'codigo_pedido' y la suma de 'cantidad' de la tabla 'detalle_pedido' agrupado por el 'codigo_pedido' y mostrando aquellos que tengan una suma mayor a 100
select codigo_pedido, sum(cantidad) as total_productos from detalle_pedido group by codigo_pedido having sum(cantidad)> 100;
go

--Request for obtaining the 'pais' and the count of clients from 'cliente' table group by 'pais' and showing those that have a count greater than 3
--Consulta para obtener el 'pais' y el conteo de clientes de la tabla 'cliente' agrupado por el 'pais' y mostrando aquellos que tengan un conteo mayor a 3
select pais, count(*) as cantidad_cliente from cliente group by pais having count(*)>3;
go

-------------------------------------------------

--Requests with inner joins
--Consutlas con inner joins
select c.nombre_cliente, p.codigo_pedido, p.fecha_pedido from cliente c inner join pedido p on c.codigo_cliente = p.codigo_cliente

select c.nombre_cliente,p.codigo_pedido, pr.nombre, dp.cantidad from cliente c inner join pedido p on c.codigo_cliente = p.codigo_cliente inner join detalle_pedido dp on p.codigo_pedido = dp.codigo_pedido inner join producto pr on dp.codigo_producto = pr.codigo_producto

--Request with left join
--Consutlas con left join
select c.nombre_cliente, p.codigo_pedido from cliente c left join pedido p on c.codigo_cliente = p.codigo_cliente

--Request with right join
--Consutla con right join
select c.nombre_cliente, p.codigo_pedido from cliente c right join pedido p on c.codigo_cliente = p.codigo_cliente