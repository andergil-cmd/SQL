create database EquiposFutbol collate utf8mb4_spanish_ci;

grant all on EquiposFutbol.* to dam_v@localhost;

use EquiposFutbol;

create table Equipos (
id_equipo int unsigned auto_increment primary key ,
nombre varchar (50) not null unique,
estadio varchar (30) not null,
aforo int default 2000,
constraint ck_aforo check (aforo <= 100),
año_fundacion int,
constraint ck_año_fundacion check(año_fundacion between 1850 and 2050),
ciudad varchar (30) not null);

create table Jugadores(
id_jugador int unsigned auto_increment primary key ,
nombre varchar (50) not null unique,
fecha_nac date not null,
id_equipo int unsigned not null,
constraint FK_Jugadores_Equipos foreign key (id_equipo)
references Equipos (id_equipo) on update cascade);

create table Partidos(
id_equipo_casa int unsigned,
id_equipo_fuera int unsigned,
constraint PK_Partidos primary key (id_equipo_casa , id_equipo_fuera),
fecha date not null,
goles_casa int unsigned default 0  not null,
goles_fuera int unsigned default 0 not null,
observaciones varchar (50),
constraint FK_Partidos_Equipos_id_equipo_casa foreign key (id_equipo_casa)
references Equipos(id_equipo) on update cascade,
constraint FK_Partidos_Equipos_id_equipo_fuera foreign key (id_equipo_fuera)
references Equipos(id_equipo) on update cascade);

create table Goles (
id_equipo_casa int unsigned,
id_equipo_fuera int unsigned,
minuto int,
constraint ck_minuto check (minuto between 0 and 130),
descripcion varchar(50) not null,
id_jugador int unsigned,
constraint PK_Goles primary key (id_equipo_casa , id_equipo_fuera,minuto),
constraint FK_Goles_Partidos foreign key (id_equipo_casa, id_equipo_fuera)
references Partidos(id_equipo_casa, id_equipo_fuera) on update cascade,
constraint FK_Goles_Jugadores foreign key (id_jugador)
references Jugadores(id_jugador) on update cascade);




