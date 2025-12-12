
use padronmunicipal_dam;
create table Municipio
	(Nombre char(5) ,
    Provincia char(5),
    NumHabitantes int 
    constraint ck_NumHabitantes check (NumHabitantes between 5 and 10000000),
    constraint PK_Municipio primary key (Nombre , Provincia));
    
desc Municipio;

Create table Vivienda
(Código int unsigned auto_increment primary key,
Dirección varchar(60) not null,
NomMun varchar(50) not null,
NomProv varchar(40) not null,
constraint UQ_Vivienda unique (Dirección, NomMun, NomProv),
Constraint FK_Municipio_Vivienda foreign key (NomMun, NomProv) 
references Municipio(Nombre, Provincia) on update cascade);

create table Persona
(NIF char(9) primary key,
Nombre varchar(40) not null,
FecNac date not null,
CódVivienda int unsigned not null,
NIFCabeza char(9) not null,
constraint FK_Vivienda_Persona foreign key (CódVivienda) 
references Vivienda (Código) on update cascade,
constraint NIF_CabezaFamilia foreign key (NIFCabeza) references Persona (NIF)
on update cascade);
    
desc Persona;

create table Posee
(NIF varchar(9),
CódVivienda int unsigned,
constraint PK_Posee primary key (NIF, CódVivienda),
constraint FK_Persona_Posee foreign key(NIF) 
references Persona(NIF) on update cascade,
constraint FK_Vivienda_Posee foreign key(CódVivienda) 
references Vivienda(Código) on update cascade);

desc Posee;