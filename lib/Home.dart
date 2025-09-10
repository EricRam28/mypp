
import 'package:flutter/material.dart';
import 'package:mypp/constantes.dart' as consta;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


//tarea
//  6 filas x 3 columnas = 18 celdas interactivas
// Fila 1 (1,2,3): Alternancia con fila 6
// Fila 2 (4,5,6): Sin funcionalidad
// Fila 3 (7,8,9): Intercambio de colores especifico
// Fila 4 (10,11,12): Sin funcionalidad
// Fila 5 (13,14,15): Celda 14 cambia toda la 
// Fila 6 (16,17,18): Sin funcionalidad

class _HomeState extends State<Home> {
  

  // Numeros: Valores que se muestran en cada celda (1-18)
  List<int> numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18];
  
  // Permitir alternancia en fila 1 sin perder datos originales
  List<int> numerosOriginales = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18];
  
  // Control de alternancia: Bandera para fila 1
  // false = valores originales (1,2,3) | true = valores de fila 6 (16,17,18)
  bool primeraFilaCambiada = false;
  
  //  Paleta especifica para cada celda
  //  colores por fila, total 18 colores unicos
  List<Color> colores = [
    Colors.red, Colors.blue, Colors.green,           // Fila 1
    Colors.orange, Colors.purple, Colors.cyan,       // Fila 2
    Colors.pink, Colors.amber, Colors.teal,          // Fila 3
    Colors.indigo, Colors.lime, Colors.brown,        // Fila 4
    Colors.deepOrange, Colors.deepPurple, Colors.lightBlue, // Fila 5
    Colors.grey, Colors.yellow, Colors.redAccent     // Fila 6
  ];

  // Funcion clave 1: Alternancia fila 1 con fila 6
  void alternarRenglon1Con6() {
    setState(() { 
      if (!primeraFilaCambiada) {
        // Primera presion: Copiar fila 6 a fila 1
        numeros[0] = numeros[15]; // 16 a posicion 1
        numeros[1] = numeros[16]; // 17 a posicion 2
        numeros[2] = numeros[17]; // 18 a posicion 3
        primeraFilaCambiada = true;
      } else {
        // Segunda presion: Restaurar valores originales
        numeros[0] = numerosOriginales[0]; // 1 a posicion 1
        numeros[1] = numerosOriginales[1]; // 2 a posicion 2
        numeros[2] = numerosOriginales[2]; // 3 a posicion 3
        primeraFilaCambiada = false;
      }
      
    });
  }

//cambia unicamente los valores de color de las celdas 7 y 9
//la celda 8 cambia su color a uno aleatorio
  void funcionRenglon3(int indice) {
    setState(() { // Actualizar interfaz visual
      if (indice == 6) { // Celda 7 (indice 6 en array)
        // Intercambio: 7 con 9
        Color temp = colores[6];  // Guardar color original de 7
        colores[6] = colores[8];  // 7 recibe color de 9
        colores[8] = temp;        // 9 recibe color original de 7
      } else if (indice == 7) { // Celda 8 (indice 7 en array)
        // Cambio individual: Solo cambia color de 8
        colores[7] = _obtenerColorAleatorio();
      } else if (indice == 8) { // Celda 9 (indice 8 en array)
        // Intercambio: 9 con 7 (mismo algoritmo que celda 7)
        Color temp = colores[8];  // Guardar color original de 9
        colores[8] = colores[6];  // 9 recibe color de 7
        colores[6] = temp;        // 7 recibe color original de 9
      }
    });
  }

  // Transformacion total de  (celda 14)
  // Cambia toda la aplicacion de una vez
// Modifica los 18 numeros y los 18 colores simultaneamente
  void cambiarTodosLosValores() {
    setState(() { // Actualizacion masiva de interfaz
      
      // Formula matematica: (numero x 2) mod 19
      // Resultado: Cada numero cambia a un nuevo valor calculado
      for (int i = 0; i < 18; i++) {
        numeros[i] = (numeros[i] * 2) % 19; // Operacion matematica
        if (numeros[i] == 0) numeros[i] = 1; // Prevenir zeros (visual)
      }
      
      //  Cada numero tiene su color especifico
      //  Numeros iguales = colores iguales (identificacion visual)
      List<Color> coloresUnicos = [
        Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple,
        Colors.cyan, Colors.pink, Colors.amber, Colors.teal, Colors.indigo,
        Colors.lime, Colors.brown, Colors.deepOrange, Colors.deepPurple,
        Colors.lightBlue, Colors.grey, Colors.yellow, Colors.redAccent
      ];
      
      for (int i = 0; i < 18; i++) {
        int valorNumero = numeros[i]; // Obtener nuevo numero calculado
        // Asignar color segun el valor (modulo para evitar desbordamiento)
        colores[i] = coloresUnicos[valorNumero % coloresUnicos.length];
      }
    });
  }

// Usa timestamp actual para seleccion pseudo-aleatoria
  Color _obtenerColorAleatorio() {
    List<Color> coloresDisponibles = [
      Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple,
      Colors.cyan, Colors.pink, Colors.amber, Colors.teal, Colors.indigo,
      Colors.lime, Colors.brown, Colors.deepOrange, Colors.deepPurple,
      Colors.lightBlue, Colors.grey, Colors.yellow, Colors.redAccent
    ];
    // Generacion pseudo-aleatoria basada en tiempo
    return coloresDisponibles[(DateTime.now().millisecondsSinceEpoch) % coloresDisponibles.length];
  }

  //  Determina que funcion ejecutar segun posicion de celda
  // indice (0-17) de la celda presionada
  // Ejecuta funcion especifica o no hace nada
  void manejarToque(int indice) {
    // Evaluacion por filas (cada fila tiene 3 celdas)
    if (indice >= 0 && indice <= 2) {
      // Fila 1 (celdas 1,2,3): Alternancia con fila 6
      alternarRenglon1Con6();
    } else if (indice >= 3 && indice <= 5) {
      // Fila 2 (celdas 4,5,6): Sin funcionalidad
      return;
    } else if (indice >= 6 && indice <= 8) {
      // Fila 3 (celdas 7,8,9): Intercambios de color especificos
      funcionRenglon3(indice);
    } else if (indice >= 9 && indice <= 11) {
      // Fila 4 (celdas 10,11,12): Sin funcionalidad
      return;
    } else if (indice >= 12 && indice <= 14) {
      // Fila 5 (celdas 13,14,15): Solo celda 14 activa
      if (indice == 13) { // Celda magica 14 (indice 13)
        cambiarTodosLosValores();
      }
      // Celdas 13 y 15 inactivas
    } else if (indice >= 15 && indice <= 17) {
      // Fila 6 (celdas 16,17,18): Sin funcionalidad
      return;
    }
  }

  // Expanded + InkWell + Container + Text
  Widget crearCelda(int indice) {
    return Expanded( // Distribucion equitativa de espacio horizontal
      child: InkWell( // Widget de interaccion con efecto ripple
        onTap: () => manejarToque(indice), // Callback de toque
        child: Container(
          margin: const EdgeInsets.all(1), // Pequeño margen para separar celdas
          color: colores[indice],
          child: Center(
            child: Text(
              '${numeros[indice]}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
  // Crear una fila completa
  Widget crearFila(int filaInicio) {
    return Expanded(
      child: Row(
        children: [
          crearCelda(filaInicio),     // Columna 1
          crearCelda(filaInicio + 1), // Columna 2
          crearCelda(filaInicio + 2), // Columna 3
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                crearFila(0),  // Fila 1: posiciones 1,2,3
                crearFila(3),  // Fila 2: posiciones 4,5,6
                crearFila(6),  // Fila 3: posiciones 7,8,9
                crearFila(9),  // Fila 4: posiciones 10,11,12
                crearFila(12), // Fila 5: posiciones 13,14,15
                crearFila(15), // Fila 6: posiciones 16,17,18
              ],
            ),
          ),
        ],
      ),
    );
  }
}
