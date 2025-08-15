import 'dart:io';

void main() {
  var a = 10;
  var name = "jhon";
  var istrue = true;
  var pi = 3.14;

  int b = 20;
  String lastname = "Ramos";
  double e = 2.718;
  bool isFalse = false;

  print("los numeros son:$a,$b");
  const piConst = 3.14; // tiempo de compilacion
  final eConst = 2.718; // tiempo de ejecucion
  print("picConst: $piConst, eConst:$eConst");
  var list = [1, 20, 3, 40, 5];
  list.add(6);
  list.add(10);
  print(list);
  list.remove(20);
  print(list);
  list.insert(0, 50);
  print(list);
  list.sort();
  print(list);

  //set
  var set = {1, 2, 2, 4, 5};
  print(set);

  set.add(6);
  print(set);
  set.remove(2);
  print(set);
  set.addAll({7, 8, 9});
  print(set);

  //map
  var map = {
    "name": "rubi",
    "edad": 39,
    "isMarried": true,
    "hobbies": ["leer", "viajar", "dormir"],
  };
  print(map);
  //operadores de map
  map["edad"] = 40;
  print(map);
  (map["hobbies"] as List).add("cocinar");
  print(map);
  map.remove("isMarried"); // remover un elemento
  print(map);

  //datos de entrada
  print("ingrese su nombre");
  String? nombre = stdin.readLineSync();
  print(nombre);
  print("ingrese su edad");
  -
  print("la edad es $edad");

  //funciones

  int suma(int a, int b) {
    return a + b;
  }

  print("digite el primer numero");
  int? valor1 = int.tryParse(stdin.readLineSync()!);
  print("digite el segundo numero");
  int? valor2 = int.tryParse(stdin.readLineSync()!);
  int result = suma(valor1!, valor2!);
  print(result);
}
