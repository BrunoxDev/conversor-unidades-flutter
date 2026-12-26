import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Conversor()));
class Conversor extends StatefulWidget { const Conversor({super.key});
  @override State<Conversor> createState() => _ConversorState(); }
class _ConversorState extends State<Conversor> {
  double valor = 0; String tipo = 'km';
  double get resultado => switch (tipo) { 'km' => valor * 1000, 'F' => valor * 9 / 5 + 32, _ => valor * 2.20462 };
  String get unidade => switch (tipo) { 'km' => 'metros', 'F' => '°F', _ => 'libras' };
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Conversor de Unidades')),
    body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
      DropdownButton<String>(value: tipo, items: const [
        DropdownMenuItem(value: 'km', child: Text('km → metros')),
        DropdownMenuItem(value: 'F', child: Text('°C → °F')),
        DropdownMenuItem(value: 'kg', child: Text('kg → libras')),
      ], onChanged: (v) => setState(() => tipo = v!)),
      TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Valor'),
        onChanged: (t) => setState(() => valor = double.tryParse(t.replaceAll(',', '.')) ?? 0)),
      const SizedBox(height: 24),
      Text('${resultado.toStringAsFixed(2)} $unidade', style: const TextStyle(fontSize: 32)),
    ])));
}
