import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    title: 'Contador',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.blue),
    home: ContadorPage(),
  ));
}

class ContadorPage extends StatefulWidget {
  @override
  _ContadorPageState createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int _count = 0;

  void _incrementar() => setState(() => _count++);
  void _decrementar() => setState(() { if (_count > 0) _count--; });
  void _reiniciar()   => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mi Contador')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Valor actual:', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text(
              '$_count',
              style: TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrementar,
                  child: Icon(Icons.remove, size: 28),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(), padding: EdgeInsets.all(16),
                  ),
                ),
                SizedBox(width: 24),
                ElevatedButton(
                  onPressed: _incrementar,
                  child: Icon(Icons.add, size: 28),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(), padding: EdgeInsets.all(16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextButton(
              onPressed: _reiniciar,
              child: Text('Reiniciar', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
