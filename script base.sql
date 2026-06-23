create database ventas;
use ventas;
create table vendedor(
	id int primary key auto_increment,
    nombre varchar(30)
);

create table cliente(
	id int primary key auto_increment,
    nombre varchar(50),
    cedula varchar(12),
    telefono varchar(15)
);

create table categoria(
	id int primary key auto_increment,
    nombre varchar(20)
);

create table producto(
	id int primary key auto_increment,
    nombre varchar(50),
    precio decimal(10,2),
    id_categoria int,
    
    constraint fk_producto_categoria
		foreign key (id_categoria)
			references categoria(id)
); 

create table venta(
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

create table detalle_venta(
	id int primary key auto_increment,
    id_venta int,
    
    constraint fk_detalle_v_venta
		foreign key (id_venta)
			references venta(id),
	id_producto int,
    
    constraint fk_detalle_v_producto
		foreign key (id_producto)
			references producto(id),
	cantidad smallint,
    precio_unitario decimal(10,2)
);
