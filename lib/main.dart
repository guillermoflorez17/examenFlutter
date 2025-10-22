import 'persona.dart';
import 'Empleado.dart';

//Prueba clase Persona.
void main(){
  var persona1 = Persona.defecto();
  var persona2 = Persona.nombrado(nombre: 'Guillermo', edad: 19);
  var persona3 = Persona.fabrica(19);
  
  persona1.mostrarInfo();
  persona2.mostrarInfo();
  persona3.mostrarInfo();

print('------');

//Prueba clase Empleado
 var empleado1 = Empleado('Alvaro', 19, 'Encargado de ventas', 1750);
 empleado1.mostrarDetalles();
 print('Tipo de salario: ${empleado1.tipoSalario}');

print('------');

//Lista de Empleados
List<Empleado> empleados = [
  Empleado('Guillermo', 19, 'Desarrollador jr', 1640),
  Empleado('Alberto', 45, 'Gestor de BBDD', 2500),
  Empleado('Sandro', 60, 'Limpieza', 1500),
  Empleado('Rocio', 45, 'Marketing digital', 2000),
  Empleado('Gerardo', 59, 'CEO', 4500),
  empleado1];

  for (var emp in empleados){
    emp.mostrarDetalles();
    print('Tipo de salario: ${emp.tipoSalario()}');
  }
  print('------');
  //Prueba del método sobrescrito
  empleado1.mostrarInfo();
}