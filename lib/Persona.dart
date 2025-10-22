class Persona {
  String nombre;
  int edad;

  //Const. nombrado
  Persona.nombrado({required this.nombre, required this.edad});
  //Const. por defecto
  Persona.defecto()
      : nombre = 'Sin nombre',
        edad = 0;
  //Const. de fabrica
  factory Persona.fabrica(int edad) {
    if (edad <= 0) {
      throw ArgumentError('La edad debe ser mayor que 0');
    }
    return Persona.nombrado(nombre: 'Persona con edad $edad', edad: edad);
  }
  void mostrarInfo() {
    print('Nombre: $nombre, Edad: $edad');
  }
}
