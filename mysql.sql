create database ventas;
use ventas;
create table vendedores(
	id int primary key auto_increment,
    nombre varchar(30)
);

create table clientes(
	id int primary key auto_increment,
    nombre varchar(25),
    apellido varchar(25),
    cedula varchar(12),
    telefono varchar(15)
);

create table categorias(
	id int primary key auto_increment,
    nombre varchar(20)
);

create table productos(
	id int primary key auto_increment,
    nombre varchar(25),
    apellido varchar(25),
    precio decimal(10,2),
    id_categoria int,
    
    constraint fk_producto_categoria
		foreign key (id_categoria)
			references categoria(id)
); 

create table ventas(
	id int primary key auto_increment,
    fecha date,
    id_cliente int,
    
    constraint fk_venta_cliente
		foreign key (id_cliente)
			references cliente(id),
	id_vendedor int,
    
    constraint fk_venta_vendedor
		foreign key (id_vendedor)
			references vendedor(id)
);

insert into vendedores values
(null,"Carlos ","Gómez"),
(null,"Mónica ","Ruiz"),
(null,"Pedro ","Sánchez"),
(null,"Javier ","León"),
(null,"Diana ","Torres");

insert into clientes values
(null,"Luis","Torres","1067890123","3005556677"),
(null,"Camilo","Díaz","1101234567","3011112233"),
(null,"Carlos","Rodríguez","1045678901","3003334455"),
(null,"Jorge","Ramírez","'1123456789","3013334455"),
(null,"Miguel","Cárdenas","1167890123","'3017778899"),
(null,"Juliana","Acosta","'1178901234","3018889900"),
(null,"Juan","Pérez","1023456789","'3001112233"),
(null,"Natalia","Silva","'1156789012","3016667788"),
(null,"Paula","Moreno","1134567890","3014445566"),
(null,"Valentina","Rojas","'1090123456","'3008889900"),
(null,"Sara","Hernández","1212345678","3024445566"),
(null,"Laura","Mendoza","1112345678","3012223344"),
(null,"Andrés","Castro","1089012345","3007778899"),
(null,"María","Gómez","1034567890","3002223344"),
(null,"Daniela","Ruiz","1190123456","3022223344"),
(null,"Kevin","López","1201234567","3023334455"),
(null,"Ana","Martínez","1056789012","3004445566"),
(null,"Felipe","Gómez","1189012345","3021112233");

insert into categorias values
(null,"Monitores"),
(null,"Computadores"),
(null,"Almacenamiento"),
(null,"Accesorios"),
(null,"Impresión");

insert into productos values
(null,"Monitor Samsung 24",850000),
(null,"Laptop Asus",3200000),
(null,"Disco SSD 1TB",350000),
(null,"Monitor LG 27",1200000),
(null,"Memoria USB 64GB",45000),
(null,"Mouse Logitech",80000),
(null,"Impresora Epson",650000),
(null,"Teclado Redragon",180000),
(null,"SSD 512GB",220000),
(null,"Laptop HP",2800000),
(null,"Laptop Lenovo",2500000),
(null,"Teclado Mecánico",250000);