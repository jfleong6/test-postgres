create table sucursal(
    id_sucursal serial primary key,
    nombre varchar(100) not null,
    direccion varchar(50) not null
);

create table clientes(
	id_cliente serial primary key,
	nombre varchar(50) not null,
	documento bigint not null,
	contacto bigint not null,
	direccion varchar(50)	
);
create table genero (
	id serial primary key, 
	genero varchar(50) not null
);

create table peliculas (
	id_flim serial primary key,
	titulo varchar(50) not null,
	id_genero int not null references genero(id),
	director varchar(50) not null,
	anio_lanzamiento int not null,
	cantidad int not null default 0,
	precio decimal(10,2) not null,
    sucurdsal int not null references sucursal(id_sucursal)
);

create table alquileres (
	id_alquiler serial primary key,
	id_cliente int not null references clientes(id_cliente),
	id_flim int not null references peliculas(id_flim),
	fecha_inicio date not null,
	fecha_devolucion date not null,
	costo_total decimal(10,2) not null
);

create table pagos(
	id_pago serial primary key,
	fecha date not null,
	id_cliente int not null references clientes(id_cliente),
	monto decimal(10,2) not null check (monto>0)	
);

insert into sucursal (nombre,direccion) values
('sucursal 1','carrera 1'),('sucursal 2','carrera 2'),
('sucursal 3','carrera 3'),('sucursal 4','carrera 4'),
('sucursal 5','carrera 5');

insert into genero (genero) values('accion'),('comedia'),
('drama'),('infantil'),('aventura');


insert into clientes (nombre,documento,contacto, direccion) 
values 
('cliente 1',123456,32152649870,'calle 20'),
('cliente 2',12856,32165495280,'calle 19'),
('cliente 3',1232456,32165495280,'calle 18'),
('cliente 4',12342856,32165259870,'calle 17'),
('cliente 5',125153456,32165498527,'calle 16'),
('cliente 6',123456,52316549870,'calle 15'),
('cliente 7',123515456,32165452970,'calle 14'),
('cliente 8',1234851556,32152649870,'calle 13'),
('cliente 9',123451556,3216549870,'calle 12'),
('cliente 10',123451556,32152649870,'calle 11'),
('cliente 11',123415556,32165495280,'calle 10');


insert into peliculas (titulo,id_genero,director, anio_lanzamiento, cantidad, precio, sucurdsal) 
values 
('flim 1',1,'dir 1',1995,50,5000, 5),
('flim 2',3,'dir 2',1995,50,5000, 4),
('flim 3',2,'dir 3',1952,50,5000, 3),
('flim 4',1,'dir 5',1982,50,5000, 2),
('flim 5',5,'dir 5',1990,50,5000, 1),
('flim 6',5,'dir 6',1991,50,5000, 5),
('flim 7',4,'dir 7',1992,50,5000, 4),
('flim 8',3,'dir 8',1993,50,5000, 3),
('flim 9',2,'dir 9',1994,50,5000, 2),
('flim 10',1,'dir 10',1994,50,5000, 1),
('flim 11',5,'dir 11',1995,50,5000, 1),
('flim 12',4,'dir 12',1996,50,5000, 2),
('flim 13',3,'dir 13',1996,50,5000, 3),
('flim 14',2,'dir 14',1997,50,5000, 4),
('flim 15',1,'dir 15',1995,50,5000, 5);

insert into pagos (fecha,id_cliente,monto) 
values 
('2025-11-1',1,50000),
('2025-11-2',2,250000),
('2025-11-3',3,20000),
('2025-11-4',4,10000),
('2025-11-5',5,5000),
('2025-11-6',6,15000);


insert into alquileres (id_cliente,id_flim,fecha_inicio,fecha_devolucion,costo_total) 
values 
(1,1,'2025-10-1','2025-10-11',500000),
(2,2,'2025-10-2','2025-10-12',500000),
(3,3,'2025-10-3','2025-10-13',500000),
(4,4,'2025-10-4','2025-10-14',500000),
(5,5,'2025-10-5','2025-10-15',500000),
(6,6,'2025-10-6','2025-10-16',500000),
(7,7,'2025-10-7','2025-10-17',500000),
(8,8,'2025-10-8','2025-10-18',500000),
(9,9,'2025-10-9','2025-10-19',500000),
(10,10,'2025-10-10','2025-10-20',500000),
(11,11,'2025-10-11','2025-10-21',500000);

select s.nombre as sucursal, sum(a.costo_total) as ingreso 
from alquileres a
join peliculas p on p.id_flim =a.id_flim
join sucursal s on p.sucurdsal = s.id_sucursal
where a.fecha_inicio between '2025-10-1' and '2025-10-31'
group by sucursal;

select c.nombre as cliente, sum(p.monto) as pagos
from pagos p
join clientes c on c.id_cliente = p.id_cliente
group by cliente
order by pagos desc
limit 1;

select g.genero as genero, count(g.genero)*100/(select count(id_flim) from alquileres)  as Porcentaje
from alquileres a
join peliculas p on p.id_flim = a.id_flim
join genero g on g.id = p.id_genero
group by genero;


select s.nombre as sucursal, count(pa.id_pago) as transaciones 
from pagos pa
join alquileres a on a.id_cliente =pa.id_cliente
join peliculas p on p.id_flim = a.id_flim
join sucursal s on p.sucurdsal = s.id_sucursal
group by sucursal
order by transaciones desc;

select p.titulo, g.genero, p.precio, p.cantidad
from peliculas p
join genero g on g.id = p.id_genero
where p.cantidad >0;


select c.nombre as cliente, a.fecha_inicio, a.fecha_devolucion, p.titulo as pelicula
from alquileres a
join clientes c on c.id_cliente = a.id_cliente
join peliculas p on p.id_flim = a.id_flim
where c.documento = 123456;

select titulo as pelicula, precio
from peliculas
where precio > 4000;

select titulo as anio_, anio_lanzamiento 
from peliculas
where anio_lanzamiento between  2020 and 2025;

















