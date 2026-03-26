import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

// ================= APP =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// ================= HOME =================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final buscador = TextEditingController();

  final List<Map<String, dynamic>> ejercicios = [
    {"title": "Salario", "icon": Icons.attach_money, "screen": const Ej01()},
    {"title": "Descuento Sueldo", "icon": Icons.money_off, "screen": const Ej02()},
    {"title": "Descuento Monto", "icon": Icons.percent, "screen": const Ej03()},
    {"title": "Tiempo en segundos", "icon": Icons.timer, "screen": const Ej04()},
    {"title": "Tiempo en minutos", "icon": Icons.access_time, "screen": const Ej05()},
    {"title": "Suma N números", "icon": Icons.calculate, "screen": const Ej06()},
    {"title": "Salario simple", "icon": Icons.work, "screen": const Ej07()},
    {"title": "Salario rápido", "icon": Icons.flash_on, "screen": const Ej08()},
    {"title": "Notas", "icon": Icons.school, "screen": const Ej09()},
    {"title": "Suma dígitos", "icon": Icons.confirmation_number, "screen": const Ej10()},
    {"title": "Factura", "icon": Icons.receipt, "screen": const Ej11()},
    {"title": "Par o Impar", "icon": Icons.filter_1, "screen": const Ej12()},
    {"title": "Factorial", "icon": Icons.functions, "screen": const Ej13()},
    {"title": "Media", "icon": Icons.bar_chart, "screen": const Ej14()},
    {"title": "Pares 20-30", "icon": Icons.format_list_numbered, "screen": const Ej15()},
    {"title": "Vocal", "icon": Icons.record_voice_over, "screen": const Ej16()},
    {"title": "Parte Decimal", "icon": Icons.numbers, "screen": const Ej17()},
    {"title": "Ecuación Cuadrática", "icon": Icons.calculate_outlined, "screen": const Ej18()},
    {"title": "Operaciones", "icon": Icons.add, "screen": const Ej19()},
    {"title": "Área Triángulo", "icon": Icons.change_history, "screen": const Ej20()},
    {"title": "Operaciones x10", "icon": Icons.repeat, "screen": const Ej21()},
    {"title": "Cubo y raíz", "icon": Icons.casino, "screen": const Ej22()},
    {"title": "Operaciones 2", "icon": Icons.calculate, "screen": const Ej23()},
    {"title": "Triángulo 2", "icon": Icons.change_history, "screen": const Ej24()},
    {"title": "Pitágoras", "icon": Icons.square_foot, "screen": const Ej25()},
    {"title": "Círculo", "icon": Icons.circle, "screen": const Ej26()},
    {"title": "Restaurante", "icon": Icons.restaurant, "screen": const Ej27()},
    {"title": "Suma desde 8", "icon": Icons.format_list_numbered, "screen": const Ej28()},
    {"title": "Caja", "icon": Icons.account_balance_wallet, "screen": const Ej29()},
    {"title": "Promedio", "icon": Icons.school, "screen": const Ej30()},
    {"title": "Deportes", "icon": Icons.sports_soccer, "screen": const Ej31()},
    {"title": "Claves", "icon": Icons.lock, "screen": const Ej32()},
  ];

  @override
  Widget build(BuildContext context) {
    final filtrados = ejercicios.where((e) {
      return (e["title"] as String)
          .toLowerCase()
          .contains(buscador.text.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Calculadora Inteligente"),
        backgroundColor: const Color.fromARGB(245, 249, 147, 197),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // BUSCADOR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: buscador,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Buscar ejercicio...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          // LISTA
          Expanded(
            child: ListView.builder(
              itemCount: filtrados.length,
              itemBuilder: (context, i) {
                final item = filtrados[i];

                return Card(
                  elevation: 6,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color.fromRGBO(233, 30, 99, 1),
                      child: Icon(
                        item["icon"] as IconData,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      item["title"] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => item["screen"] as Widget,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= COMPONENTES =================
Widget input(TextEditingController c, String label) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: TextField(
      controller: c,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.edit),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),
  );
}

Widget boton(VoidCallback f) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: ElevatedButton.icon(
      onPressed: f,
      icon: const Icon(Icons.calculate),
      label: const Text("Calcular"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
    ),
  );
}

Widget resultado(String r) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: Text(
      r,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );
}

// ================= EJERCICIOS =================

// 01
class Ej01 extends StatefulWidget {
  const Ej01({super.key});
  @override
  State<Ej01> createState() => _Ej01State();
}
class _Ej01State extends State<Ej01> {
  final h = TextEditingController(), t = TextEditingController();
  String r = "";
  void calc() {
    double horas = double.tryParse(h.text) ?? 0;
    double tarifa = double.tryParse(t.text) ?? 0;
    double salario = horas <= 40
        ? horas * tarifa
        : 40 * tarifa + (horas - 40) * (tarifa * 1.5);
    setState(() => r = "Salario: $salario");
  }
  @override
  Widget build(ctx) => Scaffold(
    appBar: AppBar(title: const Text("Ejercicio 01")),
    body: Column(children: [
      input(h,"Horas"),
      input(t,"Tarifa"),
      boton(calc),
      resultado(r)
    ]),
  );
}

// 02
class Ej02 extends StatefulWidget {
  const Ej02({super.key});
  @override
  State<Ej02> createState() => _Ej02State();
}
class _Ej02State extends State<Ej02> {
  final c = TextEditingController();
  String r = "";
  void calc() {
    double s = double.tryParse(c.text) ?? 0, d = 0;
    if (s <= 1000) d = s * 0.1;
    else if (s <= 2000) d = 1000*0.1 + (s-1000)*0.05;
    else d = 1000*0.1 + 1000*0.05 + (s-2000)*0.03;
    setState(() => r = "Neto: ${s-d}");
  }
  @override
  Widget build(ctx)=>Scaffold(
    appBar: AppBar(title: const Text("Ejercicio 02")),
    body: Column(children:[
      input(c,"Sueldo"),
      boton(calc),
      resultado(r)
    ]),
  );
}

// 03
class Ej03 extends StatefulWidget { const Ej03({super.key});
  @override State<Ej03> createState()=>_Ej03State();}
class _Ej03State extends State<Ej03>{
  final c=TextEditingController(); String r="";
  void calc(){
    double m=double.tryParse(c.text)??0;
    r = m>100 ? "Descuento: ${m*0.1}"
        : m>0 ? "Descuento: ${m*0.2}"
        : "Error";
    setState((){});
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej03")),
    body:Column(children:[input(c,"Monto"),boton(calc),resultado(r)]));
}

//04
class Ej04 extends StatefulWidget { const Ej04({super.key});
  @override State<Ej04> createState()=>_Ej04State();}
class _Ej04State extends State<Ej04>{
  final c=TextEditingController(); String r="";
  void calc(){
    int s=int.tryParse(c.text)??0;
    r = s>0&&s<60 ? "Faltan ${60-s}"
        : s>=60 ? "${s~/60} min ${s%60} seg"
        : "Error";
    setState((){});
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej04")),
    body:Column(children:[input(c,"Segundos"),boton(calc),resultado(r)]));
}

//05
class Ej05 extends StatefulWidget { const Ej05({super.key});
  @override State<Ej05> createState()=>_Ej05State();}
class _Ej05State extends State<Ej05>{
  final c=TextEditingController(); String r="";
  void calc(){
    int t=int.tryParse(c.text)??0;
    r="${t~/1440} días ${(t%1440)~/60} horas ${t%60} min";
    setState((){});
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej05")),
    body:Column(children:[input(c,"Minutos"),boton(calc),resultado(r)]));
}

//06
class Ej06 extends StatefulWidget { const Ej06({super.key});
  @override State<Ej06> createState()=>_Ej06State();}
class _Ej06State extends State<Ej06>{
  final c=TextEditingController(); String r="";
  void calc(){
    int n=int.tryParse(c.text)??0,s=0;
    for(int i=1;i<=n;i++){s+=i;}
    setState(()=>r="Suma: $s");
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej06")),
    body:Column(children:[input(c,"Número"),boton(calc),resultado(r)]));
}

//07
class Ej07 extends StatefulWidget { const Ej07({super.key});
  @override State<Ej07> createState()=>_Ej07State();}
class _Ej07State extends State<Ej07>{
  final h=TextEditingController(), t=TextEditingController(); String r="";
  void calc(){
    double a=double.tryParse(h.text)??0;
    double b=double.tryParse(t.text)??0;
    setState(()=>r="Salario: ${a*b}");
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej07")),
    body:Column(children:[input(h,"Horas"),input(t,"Tarifa"),boton(calc),resultado(r)]));
}

//08
class Ej08 extends StatefulWidget {
  const Ej08({super.key});
  @override
  State<Ej08> createState() => _Ej08State();
}
class _Ej08State extends State<Ej08> {
  final h = TextEditingController();
  final t = TextEditingController();
  String r = "";
  void calc() {
    double horas = double.tryParse(h.text) ?? 0;
    double tarifa = double.tryParse(t.text) ?? 0;
    setState(() => r = "Salario: ${horas * tarifa}");
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej08")),
    body:Column(children:[input(h,"Horas"),input(t,"Tarifa"),boton(calc),resultado(r)]));
}

//09
class Ej09 extends StatefulWidget { const Ej09({super.key});
  @override State<Ej09> createState()=>_Ej09State();}
class _Ej09State extends State<Ej09>{
  final c=TextEditingController(); String r="";
  void calc(){
    double n=double.tryParse(c.text)??0;
    setState(()=>r=n>=10.5?"Aprobado":"Desaprobado");
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej09")),
    body:Column(children:[input(c,"Nota"),boton(calc),resultado(r)]));
}

//10
class Ej10 extends StatefulWidget { const Ej10({super.key});
  @override State<Ej10> createState()=>_Ej10State();}
class _Ej10State extends State<Ej10>{
  final c=TextEditingController(); String r="";
  void calc(){
    int n=int.tryParse(c.text)??0,s=0;
    while(n!=0){s+=n%10;n~/=10;}
    setState(()=>r="Suma dígitos: $s");
  }
  Widget build(ctx)=>Scaffold(appBar:AppBar(title:Text("Ej10")),
    body:Column(children:[input(c,"Número"),boton(calc),resultado(r)]));
}
// ================= EJERCICIO 11 =================
class Ej11 extends StatefulWidget {
  const Ej11({super.key});
  @override
  State<Ej11> createState() => _Ej11State();
}

class _Ej11State extends State<Ej11> {
  final precio = TextEditingController();
  final cantidad = TextEditingController();
  String r = "";

  void calc() {
    double p = double.tryParse(precio.text) ?? 0;
    double c = double.tryParse(cantidad.text) ?? 0;

    double venta = p * c;
    double iva = venta * 0.15;
    double bruto = venta + iva;
    double descuento = bruto > 50 ? bruto * 0.05 : 0;
    double total = bruto - descuento;

    setState(() {
      r = "Venta: $venta\nIVA: $iva\nTotal: $total";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej11 Factura")),
        body: Column(children: [
          input(precio, "Precio"),
          input(cantidad, "Cantidad"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 12 =================
class Ej12 extends StatefulWidget {
  const Ej12({super.key});
  @override
  State<Ej12> createState() => _Ej12State();
}

class _Ej12State extends State<Ej12> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    int n = int.tryParse(c.text) ?? 0;

    setState(() {
      r = n % 2 == 0 ? "Par" : "Impar";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej12 Par/Impar")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 13 =================
class Ej13 extends StatefulWidget {
  const Ej13({super.key});
  @override
  State<Ej13> createState() => _Ej13State();
}

class _Ej13State extends State<Ej13> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    int n = int.tryParse(c.text) ?? 0;
    int f = 1;

    for (int i = 1; i <= n; i++) {
      f *= i;
    }

    setState(() {
      r = "Factorial: $f";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej13 Factorial")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 14 =================
class Ej14 extends StatefulWidget {
  const Ej14({super.key});
  @override
  State<Ej14> createState() => _Ej14State();
}

class _Ej14State extends State<Ej14> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    double n = double.tryParse(c.text) ?? 0;
    setState(() {
      r = "Media: ${n / 2}";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej14 Media")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 15 =================
class Ej15 extends StatefulWidget {
  const Ej15({super.key});
  @override
  State<Ej15> createState() => _Ej15State();
}

class _Ej15State extends State<Ej15> {
  String r = "";

  void calc() {
    int suma = 0;
    int producto = 1;

    for (int i = 20; i <= 30; i += 2) {
      suma += i;
      producto *= i;
    }

    setState(() {
      r = "Suma: $suma\nProducto: $producto";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej15 Pares")),
        body: Column(children: [
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 16 =================
class Ej16 extends StatefulWidget {
  const Ej16({super.key});
  @override
  State<Ej16> createState() => _Ej16State();
}

class _Ej16State extends State<Ej16> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    String v = c.text.toLowerCase();

    if ("aeiou".contains(v)) {
      r = "Es vocal";
    } else {
      r = "No es vocal";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej16 Vocal")),
        body: Column(children: [
          input(c, "Letra"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 17 =================
class Ej17 extends StatefulWidget {
  const Ej17({super.key});
  @override
  State<Ej17> createState() => _Ej17State();
}

class _Ej17State extends State<Ej17> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    double n = double.tryParse(c.text) ?? 0;

    if (n == n.toInt()) {
      r = "No tiene parte decimal";
    } else {
      r = "Tiene parte decimal";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej17 Decimal")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 18 =================
class Ej18 extends StatefulWidget {
  const Ej18({super.key});
  @override
  State<Ej18> createState() => _Ej18State();
}

class _Ej18State extends State<Ej18> {
  final a = TextEditingController();
  final b = TextEditingController();
  final c = TextEditingController();
  String r = "";

  void calc() {
    double A = double.tryParse(a.text) ?? 0;
    double B = double.tryParse(b.text) ?? 0;
    double C = double.tryParse(c.text) ?? 0;

    double d = B * B - 4 * A * C;

    if (d > 0) {
      double x1 = (-B + sqrt(d)) / (2 * A);
      double x2 = (-B - sqrt(d)) / (2 * A);
      r = "x1: $x1\nx2: $x2";
    } else if (d == 0) {
      double x = -B / (2 * A);
      r = "x: $x";
    } else {
      r = "Soluciones imaginarias";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej18 Cuadrática")),
        body: Column(children: [
          input(a, "A"),
          input(b, "B"),
          input(c, "C"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 19 =================
class Ej19 extends StatefulWidget {
  const Ej19({super.key});
  @override
  State<Ej19> createState() => _Ej19State();
}

class _Ej19State extends State<Ej19> {
  final a = TextEditingController();
  final b = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;

    r = "Suma: ${x + y}\nResta: ${x - y}\nMult: ${x * y}\nDiv: ${x / y}";

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej19 Operaciones")),
        body: Column(children: [
          input(a, "Número 1"),
          input(b, "Número 2"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 20 =================
class Ej20 extends StatefulWidget {
  const Ej20({super.key});
  @override
  State<Ej20> createState() => _Ej20State();
}

class _Ej20State extends State<Ej20> {
  final a = TextEditingController();
  final b = TextEditingController();
  final c = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;
    double z = double.tryParse(c.text) ?? 0;

    double s = (x + y + z) / 2;
    double area = sqrt(s * (s - x) * (s - y) * (s - z));

    setState(() {
      r = "Área: $area";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej20 Triángulo")),
        body: Column(children: [
          input(a, "Lado A"),
          input(b, "Lado B"),
          input(c, "Lado C"),
          boton(calc),
          resultado(r)
        ]),
      );
}
// ================= EJERCICIO 21 =================
class Ej21 extends StatefulWidget {
  const Ej21({super.key});
  @override
  State<Ej21> createState() => _Ej21State();
}

class _Ej21State extends State<Ej21> {
  final a = TextEditingController();
  final b = TextEditingController();
  String r = "";
  int contador = 0;

  void calc() {
    if (contador >= 10) {
      setState(() => r = "Límite alcanzado");
      return;
    }

    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;

    contador++;

    setState(() {
      r = "Suma: ${x + y}\nResta: ${x - y}\nMult: ${x * y}\nDiv: ${y != 0 ? x / y : 'Error'}\nIntento: $contador";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej21 Operaciones x10")),
        body: Column(children: [
          input(a, "Número 1"),
          input(b, "Número 2"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 22 =================
class Ej22 extends StatefulWidget {
  const Ej22({super.key});
  @override
  State<Ej22> createState() => _Ej22State();
}

class _Ej22State extends State<Ej22> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    double n = double.tryParse(c.text) ?? 0;

    if (n == 0) {
      r = "FIN";
    } else {
      r = "Cubo: ${pow(n, 3)}\nRaíz: ${sqrt(n)}";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej22 Cubo/Raíz")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 23 =================
class Ej23 extends StatefulWidget {
  const Ej23({super.key});
  @override
  State<Ej23> createState() => _Ej23State();
}

class _Ej23State extends State<Ej23> {
  final a = TextEditingController();
  final b = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;

    if (x == 0) {
      r = "FIN";
    } else {
      double y = double.tryParse(b.text) ?? 0;
      r =
          "Suma: ${x + y}\nResta: ${x - y}\nMult: ${x * y}\nDiv: ${y != 0 ? x / y : 'Error'}";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej23 Operaciones")),
        body: Column(children: [
          input(a, "Número 1"),
          input(b, "Número 2"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 24 =================
class Ej24 extends StatefulWidget {
  const Ej24({super.key});
  @override
  State<Ej24> createState() => _Ej24State();
}

class _Ej24State extends State<Ej24> {
  final a = TextEditingController();
  final b = TextEditingController();
  final c = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;
    double z = double.tryParse(c.text) ?? 0;

    double s = (x + y + z) / 2;
    double area = sqrt(s * (s - x) * (s - y) * (s - z));

    setState(() => r = "Área: $area");
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej24 Triángulo")),
        body: Column(children: [
          input(a, "Lado A"),
          input(b, "Lado B"),
          input(c, "Lado C"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 25 =================
class Ej25 extends StatefulWidget {
  const Ej25({super.key});
  @override
  State<Ej25> createState() => _Ej25State();
}

class _Ej25State extends State<Ej25> {
  final a = TextEditingController();
  final b = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;

    double h = sqrt(x * x + y * y);

    setState(() => r = "Hipotenusa: $h");
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej25 Pitágoras")),
        body: Column(children: [
          input(a, "Cateto A"),
          input(b, "Cateto B"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 26 =================
class Ej26 extends StatefulWidget {
  const Ej26({super.key});
  @override
  State<Ej26> createState() => _Ej26State();
}

class _Ej26State extends State<Ej26> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    double r1 = double.tryParse(c.text) ?? 0;
    double pi = 3.14;

    double l = 2 * pi * r1;
    double a = pi * pow(r1, 2);
    double v = (4 / 3) * pi * pow(r1, 3);

    setState(() {
      r = "Longitud: $l\nÁrea: $a\nVolumen: $v";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej26 Círculo")),
        body: Column(children: [
          input(c, "Radio"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 27 =================
class Ej27 extends StatefulWidget {
  const Ej27({super.key});
  @override
  State<Ej27> createState() => _Ej27State();
}

class _Ej27State extends State<Ej27> {
  final c = TextEditingController();
  String r = "";
  double total = 0;

  void calc() {
    double consumo = double.tryParse(c.text) ?? 0;

    if (consumo > 130) consumo *= 0.85;

    total += consumo;

    setState(() => r = "Total acumulado: $total");
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej27 Restaurante")),
        body: Column(children: [
          input(c, "Consumo"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 28 =================
class Ej28 extends StatefulWidget {
  const Ej28({super.key});
  @override
  State<Ej28> createState() => _Ej28State();
}

class _Ej28State extends State<Ej28> {
  final c = TextEditingController();
  String r = "";

  void calc() {
    int n = int.tryParse(c.text) ?? 0;
    int suma = 0;

    for (int i = 8; i <= n; i++) {
      suma += i;
    }

    setState(() => r = "Suma: $suma");
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej28 Suma desde 8")),
        body: Column(children: [
          input(c, "Número"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 29 =================
class Ej29 extends StatefulWidget {
  const Ej29({super.key});
  @override
  State<Ej29> createState() => _Ej29State();
}

class _Ej29State extends State<Ej29> {
  final c = TextEditingController();
  String r = "";
  double caja = 371;
  double egresos = 0;

  void calc() {
    double e = double.tryParse(c.text) ?? 0;

    if (e == -1) {
      r = "Total egresos: $egresos\nRestante: ${caja - egresos}";
    } else {
      egresos += e;
      r = "Egresos acumulados: $egresos";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej29 Caja")),
        body: Column(children: [
          input(c, "Egreso"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 30 =================
class Ej30 extends StatefulWidget {
  const Ej30({super.key});
  @override
  State<Ej30> createState() => _Ej30State();
}

class _Ej30State extends State<Ej30> {
  final a = TextEditingController();
  final b = TextEditingController();
  String r = "";

  void calc() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;

    double p = (x + y) / 2;

    r = "Promedio: $p\n${p >= 10.5 ? 'Aprobado' : 'Desaprobado'}";

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej30 Promedio")),
        body: Column(children: [
          input(a, "Nota 1"),
          input(b, "Nota 2"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 31 =================
class Ej31 extends StatefulWidget {
  const Ej31({super.key});
  @override
  State<Ej31> createState() => _Ej31State();
}

class _Ej31State extends State<Ej31> {
  final c = TextEditingController();
  String r = "";

  int fut = 0, basq = 0, voley = 0, aje = 0;

  void calc() {
    String d = c.text.toLowerCase();

    if (d == "futbol") fut++;
    else if (d == "basquet") basq++;
    else if (d == "voley") voley++;
    else if (d == "ajedrez") aje++;

    setState(() {
      r = "Futbol: $fut\nBasquet: $basq\nVoley: $voley\nAjedrez: $aje";
    });
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej31 Deportes")),
        body: Column(children: [
          input(c, "Deporte"),
          boton(calc),
          resultado(r)
        ]),
      );
}

// ================= EJERCICIO 32 =================
class Ej32 extends StatefulWidget {
  const Ej32({super.key});
  @override
  State<Ej32> createState() => _Ej32State();
}

class _Ej32State extends State<Ej32> {
  final c1 = TextEditingController();
  final c2 = TextEditingController();
  final c3 = TextEditingController();
  final c4 = TextEditingController();
  final c5 = TextEditingController();

  String r = "";

  void calc() {
    if (c1.text == "tienes" &&
        c2.text == "que ser" &&
        c3.text == "invitado" &&
        c4.text == "para" &&
        c5.text == "ingresar") {
      r = "BIENVENIDO 🎉";
    } else {
      r = "TE EQUIVOCASTE ❌";
    }

    setState(() {});
  }

  Widget build(ctx) => Scaffold(
        appBar: AppBar(title: Text("Ej32 Claves")),
        body: Column(children: [
          input(c1, "Clave 1"),
          input(c2, "Clave 2"),
          input(c3, "Clave 3"),
          input(c4, "Clave 4"),
          input(c5, "Clave 5"),
          boton(calc),
          resultado(r)
        ]),
      );
}