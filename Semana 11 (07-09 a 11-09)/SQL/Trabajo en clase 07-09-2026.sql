--¿Cuál es el total vendido por sucursal?
select s.nombre, sum(h.total) as Total_Vendido
from Dim_Sucursal s 
inner join Hechos_Ventas h 
on s.sucursal_id=h.sucursal_id 
group by s.nombre
order by sum(h.total) desc;

--¿Cuáles son los 5 productos más vendidos en unidades?
select top 5 p.nombre_producto, sum(h.cantidad) as Total_Unidades_Vendidas
from Hechos_Ventas h 
inner join Dim_Producto p 
on h.producto_id = p.producto_id 
group by p.nombre_producto
order by sum(cantidad) desc;

--¿Cuál es el ticket promedio según el tipo de cliente?
select c.es_frecuente, sum(total)/count(*) as Ticket_Promedio 
from Hechos_Ventas h 
inner join Dim_Cliente c 
on h.cliente_id = c.cliente_id 
group by c.es_frecuente;

select
case
when h.cliente_id is null then 'Sin identificar (walk-in)'
when c.es_frecuente = 1 then 'Cliente frecuente'
else 'Cliente no frecuente'
end as segmento,
round(avg(h.total), 0) as ticket_promedio,
count(*) as num_ventas
from hechos_ventas h
left join dim_cliente c
on h.cliente_id = c.cliente_id
group by
case
when h.cliente_id is null then 'Sin identificar (walk-in)'
when c.es_frecuente = 1 then 'Cliente frecuente'
else 'Cliente no frecuente'
end
order by ticket_promedio desc;

--¿Cómo varían las ventas según el día de la semana?
select t.dia_semana, sum(h.total) as Total_Vendido, count(*) as Cantidad_Ventas
from Hechos_Ventas h 
inner join Dim_Tiempo t 
on h.fecha_id = t.fecha_id 
group by t.dia_semana
order by sum(h.total) desc;

--¿Qué categoría de producto genera más ingresos?
select c.nombre, sum(h.total) as Total_Vendido 
from Hechos_Ventas h 
inner join Dim_Producto p  
on h.producto_id=p.producto_id 
inner join Dim_Categoria c 
on p.categoria_id = c.categoria_id 
group by c.nombre 
order by sum(h.total) desc;

--¿Cuántas ventas de mostrador (sin cliente) hay por sucursal?
select s.nombre, count(*) as Ventas_Sin_Cliente 
from Hechos_Ventas h 
inner join Dim_Sucursal s 
on h.sucursal_id = s.sucursal_id 
where h.cliente_id is null 
group by s.nombre 
order by count(*) desc

--¿Quiénes son los 3 clientes frecuentes que más han gastado?
select top 3 c.nombre, sum(h.total) as Total_Gastado, count(*) as Total_Ventas
from Hechos_Ventas h 
inner join Dim_Cliente c 
on h.cliente_id = c.cliente_id 
where c.es_frecuente = 1 
group by c.nombre 
order by sum(h.total) desc
