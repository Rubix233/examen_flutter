import 'persona.dart';

class Empleado extends Persona {
  String puesto;
  double salario;

  Empleado(String nombre, int edad, this.puesto, this.salario)
    : super(nombre: nombre, edad: edad);

  Function mostrarDetalles() {
    return () =>
        'Empleado: $nombre, Edad: $edad, Puesto: $puesto, Salario: $salario';
  }

  Function tipoSalario() {
    if (salario < 1200) {
      return () => 'bajo';
    } else if (salario > 1700) {
      return () => 'alto';
    } else {
      return () => 'medio';
    }
  }

  @override
  Function mostrarInfo() {
    return () =>
        super.mostrarInfo()() +
        '\nPuesto: $puesto, Salario: $salario, Tipo de salario: ${tipoSalario()()}';
  }
}
