import 'persona.dart';

class Empleado extends Persona{
  String puesto;
  double salario;
  //Primer const.
  Empleado(String nombre, int edad, this.puesto, this.salario)
  :super.nombrado(nombre: nombre, edad: edad){
    if (salario <0){
      throw ArgumentError("El salario no puede ser negativo");
    }
  }
  //Imprime toda la info.
  void mostrarDetalles(){
    print('Puesto: $puesto, Salario: $salario');
  }
  String tipoSalario(){
    if (salario < 1200) return 'Salario bajo';
    if (salario <1700) return 'Salario medio';
    return 'Salario alto';
  }
  @override
  void mostrarInfo(){
    super.mostrarInfo();
    print('Puesto: $puesto, Salario: $salario, Tipo de salario: $tipoSalario()');
  }
}