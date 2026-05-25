import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConfirmarAsistencia(),
    );
  }
}  



class ContadorPuntos extends StatefulWidget {
  const ContadorPuntos({super.key});

  @override
  State<ContadorPuntos> createState() => _ContadorPuntosState();
}

class _ContadorPuntosState extends State<ContadorPuntos> {
  int puntos = 0;

  void sumar(){
    setState(() {
      puntos++;
    });
  }

  void restar(){
    setState(() {
      puntos--;
    });
  }

  void reiniciar(){
    setState(() {
      puntos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador de Puntos'),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, size: 80, color: Colors.orange,),
            SizedBox(height: 20,),
            Text(
              '$puntos',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: restar,
                  child: Text('-'),
                ),

                SizedBox(width: 10,),

                ElevatedButton(
                  onPressed: sumar,
                  child: Text('+'),
                ),

                SizedBox(width: 10,),

                ElevatedButton(
                  onPressed: reiniciar,
                  child: Text('Reiniciar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



class MensajesMotivacion extends StatefulWidget {
  const MensajesMotivacion({super.key});

  @override
  State<MensajesMotivacion> createState() => _MensajesMotivacionState();
}

class _MensajesMotivacionState extends State<MensajesMotivacion> {
  String mensaje = 'Presiona el botón';

  void cambiarMensaje(){
    setState(() {
      mensaje = 'Sigue practicando';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mensajes Motivacionales'),
        backgroundColor: Colors.green,
      ),

      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 300,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.green,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite, size: 80, color: Colors.green,),
              SizedBox(height: 20,),
              Text(
                mensaje,
                style: TextStyle(color: Colors.green, fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20,),

              ElevatedButton(
                onPressed: cambiarMensaje,
                child: Text('Cambiar mensaje'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class CambiarColorTarjeta extends StatefulWidget {
  const CambiarColorTarjeta({super.key});

  @override
  State<CambiarColorTarjeta> createState() => _CambiarColorTarjetaState();
}

class _CambiarColorTarjetaState extends State<CambiarColorTarjeta> {
  Color colorCaja = Colors.blue;
  String nombreColor = "Azul";

  void cambiarAzul(){
    setState(() {
      colorCaja = Colors.blue;
      nombreColor = "Azul";
    });
  }

  void cambiarVerde(){
    setState(() {
      colorCaja = Colors.green;
      nombreColor = "Verde";
    });
  }

  void cambiarMorado(){
    setState(() {
      colorCaja = Colors.purple;
      nombreColor = "Morado";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 243, 240, 255),

      appBar: AppBar(
        title: Text('Cambiar Color'),
        backgroundColor: const Color.fromARGB(255, 223, 118, 126),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 320,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: const Color.fromARGB(255, 223, 118, 126),
              width: 2,
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: colorCaja,
                  borderRadius: BorderRadius.circular(15),
                  ),
                ),

              SizedBox(height: 20,),
              Text(
                nombreColor,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),

              SizedBox(height: 20,),

              ElevatedButton(
                onPressed: cambiarAzul,
                child: Text('Azul'),
              ),

              SizedBox(height: 10,),

              ElevatedButton(
                onPressed: cambiarVerde,
                child: Text('Verde'),
              ),

              SizedBox(height: 10,),

              ElevatedButton(
                onPressed: cambiarMorado,
                child: Text('Morado'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class MostrarInformacionFlutter extends StatefulWidget {
  const MostrarInformacionFlutter({super.key});

  @override
  State<MostrarInformacionFlutter> createState() => _MostrarInformacionFlutterState();
}

class _MostrarInformacionFlutterState extends State<MostrarInformacionFlutter> {
  bool mostrarTexto = false;

  void cambiarInformacion(){
    setState(() {
      mostrarTexto = !mostrarTexto;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Información Flutter'),
        backgroundColor: const Color.fromARGB(255, 164, 241, 119),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Column(

          children: [
            Icon(Icons.info, size: 80, color: const Color.fromARGB(255, 164, 241, 119),),
            SizedBox(height: 20,),

            if(mostrarTexto)
            Text('Flutter sirve para crear aplicaciones móviles.', style: TextStyle(color: const Color.fromARGB(255, 164, 241, 119), fontSize: 20, fontWeight: FontWeight.bold),),

            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: cambiarInformacion,
              child: Text(mostrarTexto ? 'Ocultar información' : 'Mostrar información'),
            ),
          ],
        ),
      ),
    );
  }
}



class FormularioAprendiz extends StatefulWidget {
  const FormularioAprendiz({super.key});

  @override
  State<FormularioAprendiz> createState() => _FormularioAprendizState();
}

class _FormularioAprendizState extends State<FormularioAprendiz> {

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController programaController = TextEditingController();
  final TextEditingController ciudadController = TextEditingController();

  String resultado = 'Completa la información';

  void mostrarInformacion(){
    setState(() {
      resultado = 'Hola ${nombreController.text}. Estudias ${programaController.text} y vives en ${ciudadController.text}.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text('Formulario'),
        backgroundColor: Colors.teal,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15,),

            TextField(
              controller: programaController,
              decoration: InputDecoration(
                labelText: 'Programa',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15,),

            TextField(
              controller: ciudadController,

              decoration: InputDecoration(
                labelText: 'Ciudad',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: mostrarInformacion,
              child: Text('Mostrar'),
            ),

            SizedBox(height: 20,),
            Text(resultado, style: TextStyle(color: Colors.teal, fontSize: 20, fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }
}



class ConfirmarAsistencia extends StatefulWidget {
  const ConfirmarAsistencia({super.key});

  @override
  State<ConfirmarAsistencia> createState() => _ConfirmarAsistenciaState();
}

class _ConfirmarAsistenciaState extends State<ConfirmarAsistencia> {
  bool asistencia = false;

  void cambiarAsistencia(bool? value){
    setState(() {
      asistencia = value!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Asistencia'),
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(

          children: [
            Icon(Icons.check_circle, size: 80, color: Colors.indigo,),
            SizedBox(height: 20,),
            CheckboxListTile(
              title: Text('Confirmar asistencia'),
              value: asistencia,
              onChanged: cambiarAsistencia,
            ),

            SizedBox(height: 20,),

            Text(
              asistencia ? 'Asistencia confirmada' : 'Asistencia pendiente',
              style: TextStyle(color: Colors.indigo, fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}