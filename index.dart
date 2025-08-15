import 'dart:ffi';
import 'dart:io';
import 'dart:math';

//funcion ejercicio 1
double mult(double velocidad, double tiempo) {
  return velocidad * tiempo;
}

//funcion ejercicio2
double div(double nota1, double nota2, double nota3) {
  return (nota1 + nota2 + nota3) / 3;
}

//funcion ejercicio 3 
int totalp(int totalpg, int totalpe) {
  return (totalpg + totalpe);
}

// funcion ejercicio 4
int operacionTotalDevengado(int a, int b) {
  return a * b;
}

// funcion ejercicio 5
double tHipotenusa(double a, double b) {
  return sqrt(pow(a, 2) + pow(b, 2));
}

// funcion ejercicio 6
double temperatura(int a) {
  return (a * 1.8) + 32;
}

void main() {
  bool continuar = true;
  while (continuar) {
    print("Elija el ejercicio a ejecutar (1-6, 0 para salir): ");
    int opcion = int.tryParse(stdin.readLineSync()!) ?? 0;

    switch (opcion) {
      case 1:
        print("velocidad del vehiculo");
        double? velocidad = double.tryParse(stdin.readLineSync()!);
        print("ingrese el tiempo ");
        double? tiempo = double.tryParse(stdin.readLineSync()!);
        double result = mult(velocidad!, tiempo!);
        print("distancia es igual a $result metros");
        break;

      case 2:
        //ejercicio 2
        print("ingrese la nota 1");
        double? nota1 = double.tryParse(stdin.readLineSync()!);
        print("ingrese la nota 2");
        double? nota2 = double.tryParse(stdin.readLineSync()!);
        print("ingrese la nota 3");
        double? nota3 = double.tryParse(stdin.readLineSync()!);
        double promedio = div(nota1!, nota2!, nota3!);
        print("el promedio es $promedio");

        break;

      case 3:
        // ejercicio 3

        const pg = 3;
        const pe = 1;
        const pp = 0;

        print("ingrese la cantidad de partidos ganados");
        int? g = int.tryParse(stdin.readLineSync()!);
        int? totalpg = (pg! * g!);

        print("ingrese la cantidad de partidos empatados ");
        int? e = int.tryParse(stdin.readLineSync()!);
        int? totalpe = (pe! * e!);

        print("ingrese la cantidad de partidos perdidos ");
        int? p = int.tryParse(stdin.readLineSync()!);
        int? totalpp = (pp! * p!);

        int total = totalp(totalpg!, totalpe!);
        print("total puntos $total");

        break;

      case 4:
        //Ejercicio 4
        print("Ingrese su nombre:");
        String? nombre = stdin.readLineSync();
        print("Ingrese la cantidad de horas laboradas en el mes:");
        int? Horas = int.tryParse(stdin.readLineSync()!);
        print("Ingrese la tarifa por hora");
        int? TPorHora = int.tryParse(stdin.readLineSync()!);
        int TotalDevengado = operacionTotalDevengado(Horas!, TPorHora!);

        print("Nombre: $nombre");
        print("Cantidad Horas: $Horas");
        print("Total devengado: $TotalDevengado");
        break;
      case 5:
        //Ejercicio 5
        print("Ingrese el valor del lado 1:");
        double? a = double.tryParse(stdin.readLineSync()!);
        print("Ingrese el valor segundo lado 2:");
        double? b = double.tryParse(stdin.readLineSync()!);

        double resultadoHipotenusa = tHipotenusa(a!, b!);
        print('La hipotenusa del rectangulo es: $resultadoHipotenusa');
        break;
      case 6:
        //Ejercicio 6
        print("ingrese el valor de la temperatura");
        int? temperaturaC = int.tryParse(stdin.readLineSync()!);
        double Operacion = temperatura(temperaturaC!);
        print(
          "La temperatura  transformada a grados Farenheit es: $Operacion F",
        );
        break;
      case 0:
        continuar = false;
        print("cerrando el programa");
        break;
    }
  }
}
