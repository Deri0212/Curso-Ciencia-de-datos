--Request to use 'db_jardineria' database
--Consulta para usar la base de datos 'db_jardineria'
use db_jardineria
go

------------------------------------------------------------------

--New request
--Nuevas consultas

--Request to obtain 'nombre_cliente', 'ciudad' and 'region' from 'cliente' where 'region' is null
--Consulta para obtener 'nombre_cliente', 'ciudad' y 'region' de 'cliente' donde 'region' es nulo
select nombre_cliente, ciudad, region from cliente where region is null;
go

--Request to obtain 'nombre', 'apellido1' and 'codigo_jefe' from 'empleado' where 'codigo_jefe' is null
--Consulta para obtener 'nombre', 'apellido1' y 'codigo_jefe' de 'empleado' donde 'codigo_jefe' es nulo
select nombre, apellido1, codigo_jefe from empleado where codigo_jefe is null;
go

--Request to obtain 'codigo_pedido', 'fecha_pedido' and 'fecha_entrega' from 'pedido' where 'fecha_entrega' is null
--Consulta para obtener 'codigo_pedido', 'fecha_pedido' y 'fecha_entrega' de 'pedido' donde 'fecha_entrega' es nulo
select codigo_pedido, fecha_pedido, fecha_entrega from pedido where fecha_entrega is null;
go

--Request to obtain 'nombre_cliente' and 'limite_credito' from 'cliente' where 'limite_credito' is not null
--Consulta para obtener 'nombre_cliente' y 'limite_credito' de 'cliente' donde 'limite_credito' no es nulo
select nombre_cliente,limite_credito from cliente where limite_credito is not null;
go

--Request to obtain 'ciudad' and 'linea_direccion2' from 'oficina' where 'linea_direccion2' is not null
--Consulta para obtener 'ciudad' y 'linea_direccion2' de 'oficina' donde 'linea_direccion2' no es nulo
select ciudad, linea_direccion2 from oficina where linea_direccion2 is not null;
go

------------------------------------------------------------------
--Request with coalesce
--Consultas con coalesce

--Coalesce is a function that return the first non-null value
--Coalesce es una funcion que retorna el primer valor no nulo

--Request to obtain 'nombre_cliente' and 'region' and if its null returns 'Sin region' from 'cliente'
--Consulta para obtener 'nombre_cliente' y 'region' y si es nulo devuelve 'Sin region' de 'cliente'
select nombre_cliente, coalesce(region, 'Sin region') as region from cliente;
go

--Request to obtain 'nombre', 'apellido1' and 'codigo_jefe' and if its null returns 'No tiene jefe' from 'empleado'
--Consulta para obtener 'nombre', 'apellido1' y 'codigo_jefe' y si es nulu devuelve 'No tiene jefe' de 'empleado'
select nombre, apellido1, coalesce(cast(codigo_jefe as varchar), 'No tiene jefe') as jefe from empleado

--Request to obtain 'codigo_pedido' and 'comentarios' and if its null returns 'Sin comentario' from 'pedido'
--Consulta para obtener 'codigo_pedido' y 'comentarios' y si es nulo devuelve 'Sin comentario' de 'pedido'
select codigo_pedido, coalesce(comentarios, 'Sin comentario') as comentarios from pedido;
go

--Request to obtain 'nombre_cliente', 'region' and 'limite_credito' from 'cliente' where 'region' and 'limite_credito' are not null
--Consulta para obtener 'nombre_cliente', 'region' y 'limite_credito' de 'cliente' donde 'region' y 'limite_credito' no son nulos
select nombre_cliente, region, limite_credito from cliente where region is not null and limite_credito is not null;
go

------------------------------------------------------------------

--Creation of views
--Creacion de vistas

--Creation of the view 'vista_cliente', where it select 'nombre_cliente', 'ciudad' and 'pais' from 'cliente'
--Creacion de la vista 'vista_cliente', donde selecciona 'nombre_cliente', 'ciudad' y 'pais' de 'cliente'
create view vista_cliente as select nombre_cliente, ciudad, pais from cliente;
go

--Request of the view 'vista_cliente'
--Consulta de la vista 'vista_cliente'
select * from vista_cliente;
go

--Creation of the view 'vista_productos_caros', where it select 'nombre' and 'precio_venta' from 'producto' where 'precio_venta' is greater than 100
--Creacion de la vista 'vista_productos_caros', donde selecciona 'nombre' y 'precio_venta' de 'producto' donde 'precio_venta' es mayor a 100
create view vista_productos_caros as select nombre, precio_venta from producto where precio_venta>100;
go

--Request of the view 'vista_productos_caros'
--Consulta de la vista 'vista_productos_caros'
select * from vista_productos_caros;
go

--Creation of the view 'vista_join_cliente_pedido', where it select 'codigo_cliente', 'nombre_cliente' and 'fecha_pedido' from the join of 'cliente' and 'pedido'
--Creacion de la vista 'vista_join_cliente_pedido', donde selecciona 'codigo_cliente', 'nombre_cliente' y 'fecha_pedido' de 'producto' del join de 'cliente' y 'pedido'
create view vista_join_cliente_pedido as select c.codigo_cliente, c.nombre_cliente,p.fecha_pedido from cliente c inner join pedido p on c.codigo_cliente = p.codigo_cliente;
go

--Request of the view 'vista_join_cliente_pedido'
--Consulta de la vista 'vista_join_cliente_pedido'
select * from vista_join_cliente_pedido;
go

--Creation of the view 'vista_total_pagos_cliente', where it select 'codigo_cliente' and the sum of 'total' from 'pago'
--Creacion de la vista 'vista_total_pagos_cliente', donde selecciona 'codigo_cliente' y la suma de 'total' de 'pago'
create view vista_total_pagos_cliente as select codigo_cliente, sum(total) as total_pagado from pago group by codigo_cliente;
go

--Request of the view 'vista_total_pagos_cliente'
--Consulta de la vista 'vista_total_pagos_cliente'
select * from vista_total_pagos_cliente;
go

--Creation of the view 'vista_total_pagos_cliente_max', where it select 'codigo_cliente' and the max of 'total' from 'pago'
--Creacion de la vista 'vista_total_pagos_cliente_max', donde selecciona 'codigo_cliente' y el maximo de 'total' de 'pago'
create view vista_total_pagos_cliente_max as select codigo_cliente, max(total) as maximo_pagado from pago group by codigo_cliente;
go

--Request of the view 'vista_total_pagos_cliente_max'
--Consulta de la vista 'vista_total_pagos_cliente_max'
select * from vista_total_pagos_cliente_max;
go

------------------------------------------------------------------
--Request with cte(Common table expressions)
--Consulta con cte(Extresiones de tabla	comunes)

--CTEs are a temporary value set to store results
--CTEs son un conjunto de valores temporables para guardar resultados

--Request to obtain 'nombre' and 'precio_venta' from 'producto' where the 'precio_venta' is greater than the average of 'precio_venta'
--Consulta para obtener 'nombre' y 'precio_venta' de 'producto' donde el 'precio_venta' es mayor que el promedio de 'precio_venta'
with promedio as (select avg(precio_venta) as precio_promedio from producto) select nombre, precio_venta from producto, promedio where precio_venta > promedio.precio_promedio;
go