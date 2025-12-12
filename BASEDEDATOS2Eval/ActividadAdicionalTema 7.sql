select NomEmp, Salario+Comision Sueldo
from Empleado
where Comision is not null;

select NumEmp , NomEmp, Salario
from Empleado E inner join Departamento D on E.NumDep = D.NumDep
where Salario between 1500 and 2000 and E.NumDep = 3;

select *
from Departamento
where Localidad Like 'a%';

select NomEmp, Puesto, Salario
from Empleado 
where FecIngreso like '2018%'
order by Salario desc;

select NomEmp, Salario, Comision
from Empleado
where Comision > salario * 0.2;

select NumEmp, NomEmp, Salario
from Empleado E inner join Departamento D on E.NumDep = D.NumDep
where D.NumDep = 1 or D.NumDep = 2
order by NomEmp;

select NumEmp, NomEmp, Puesto, Salario
from Empleado
where NumEmpJefe is null;

select NomEmp, Salario, Comision,  round(Comision/Salario, 2) PorcentajeComision
from Empleado
where comision is not null
order by PorcentajeComision;

select NomEmp, Puesto, Salario
from Empleado
where Puesto != 'Vendedor' and Puesto != 'Director';
