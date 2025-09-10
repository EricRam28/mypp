import 'package:flutter/material.dart';
import 'login.dart';

/// Función principal de la aplicación - Punto de entrada
/// Esta función se ejecuta cuando la aplicación inicia
/// Llama a runApp() que inicializa el framework de Flutter
void main() {
  runApp(const MyApp());
}


//===== CLASES SIN ESTADO (StatelessWidget) =====

/// MyApp es el widget raíz de la aplicación
/// Es un StatelessWidget porque no maneja estado interno
/// Su propósito es configurar la estructura general de la app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Método build() - Construye la interfaz de usuario
  /// Se ejecuta cada vez que el widget necesita ser renderizado
  /// Contexto: Define la configuración global de la aplicación
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // Configuración del tema visual de la aplicación
        // Define colores, tipografías y estilos que se usan en toda la app
        //
        // NOTA: Puedes cambiar seedColor para ver diferentes temas
        // El hot reload preserva el estado de la aplicación
        // Para reiniciar completamente usar hot restart
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Establece la pantalla inicial como Login
      home: const Login(),
    );
  }
}

//===== CLASES CON ESTADO (StatefulWidget) =====

/// MyHomePage es el widget principal de la pantalla de inicio
/// Es un StatefulWidget porque maneja estado interno (el contador)
/// Contexto: Representa una pantalla que puede cambiar su apariencia
/// basándose en interacciones del usuario
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  /// Propiedad final que almacena el título de la pantalla
  /// Es 'final' porque los valores en StatefulWidget son inmutables
  /// El estado mutable se maneja en la clase State asociada
  final String title;

  /// Método createState() - Crea la instancia del estado
  /// Contexto: Conecta el StatefulWidget con su clase State
  /// Cada StatefulWidget debe tener su propia clase State
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

/// Clase State que maneja el estado mutable de MyHomePage
/// Contexto: Aquí se define la lógica y el estado que puede cambiar
class _MyHomePageState extends State<MyHomePage> {
  /// Variable de estado que almacena el valor del contador
  /// Contexto: Esta variable puede cambiar durante el ciclo de vida del widget
  int _counter = 0;

  /// Función para incrementar el contador
  /// Contexto: Se ejecuta cuando el usuario presiona el botón flotante
  /// setState() le dice a Flutter que vuelva a renderizar el widget
  void _incrementCounter() {
    setState(() {
      // setState() marca el widget como "sucio" y programa una reconstrucción
      // Solo los widgets que dependan de _counter se vuelven a construir
      _counter++;
    });
  }

  /// Método build() - Construye la interfaz de usuario
  /// Contexto: Se ejecuta cada vez que setState() es llamado
  /// Define la estructura visual de la pantalla principal
  @override
  Widget build(BuildContext context) {

    // Este método se ejecuta cada vez que setState es llamado
    // Flutter optimiza estas reconstrucciones para ser muy rápidas
    return Scaffold(
      /// AppBar - Barra superior de la aplicación
      /// Contexto: Proporciona navegación y título de la pantalla
      appBar: AppBar(
        // Usa el color inverso del tema para el fondo
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Accede al título desde el widget padre usando widget.title
        title: Text(widget.title),
      ),
      
      /// Body - Contenido principal de la pantalla
      /// Contexto: Contiene la interfaz principal que ve el usuario
      body: Center(
        // Center: Widget de layout que centra su hijo
        child: Column(
          // Column: Organiza sus hijos verticalmente
          // mainAxisAlignment centra los elementos en el eje principal (vertical)
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            /// Texto explicativo estático
            const Text('You have pushed the button this many times:'),
            
            /// Texto dinámico que muestra el valor del contador
            /// Contexto: Se actualiza cada vez que _counter cambia
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      
      /// FloatingActionButton - Botón flotante de acción
      /// Contexto: Permite al usuario interactuar para incrementar el contador
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter, // Función que se ejecuta al presionar
        tooltip: 'Increment', // Texto de ayuda al mantener presionado
        child: const Icon(Icons.add), // Icono de suma
      ),
    );
  }
}