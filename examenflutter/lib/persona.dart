class Persona {
  String nombre;
  int edad;

  Persona({required this.nombre, required this.edad});

  Persona.defecto() : nombre = 'Desconocido', edad = 0;

  factory Persona.fabrica(int edad) {
    if (edad <= 0) {
      throw ArgumentError('La edad debe ser mayor que 0');
    }
    return Persona(nombre: 'Persona con edad $edad ', edad: edad);
  }

  Function mostrarInfo() {
    return () => 'Nombre: $nombre, Edad: $edad';
  }
}
