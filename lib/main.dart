import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const VolumeCalculatorApp());
}

class VolumeCalculatorApp extends StatelessWidget {
  const VolumeCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

//  HOME PAGE
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final shapes = [
      {
        'title': 'Kubus',
        'subtitle': 'V = s³',
        'icon': Icons.crop_square,
        'color': const Color(0xFF1565C0),
        'page': const KubusPage(),
      },
      {
        'title': 'Tabung',
        'subtitle': 'V = π × r² × t',
        'icon': Icons.opacity,
        'color': const Color(0xFF2E7D32),
        'page': const TabungPage(),
      },
      {
        'title': 'Bola',
        'subtitle': 'V = 4/3 × π × r³',
        'icon': Icons.circle,
        'color': const Color(0xFFC62828),
        'page': const BolaPage(),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text(
          'Kalkulator Volume',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
body: Column(
        children: [
          // Header Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              children: [
                const Icon(Icons.calculate_rounded,
                    size: 56, color: Colors.white70),
                const SizedBox(height: 8),
                const Text(
                  'Pilih Bangun Ruang',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Hitung volume dengan mudah & cepat',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.75), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: shapes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, i) {
                final s = shapes[i];
                return _ShapeCard(
                  title: s['title'] as String,
                  subtitle: s['subtitle'] as String,
                  icon: s['icon'] as IconData,
                  color: s['color'] as Color,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => s['page'] as Widget)),
                );
              },
            ),
          ),
          // Footer
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: const Text(
              'Created By L200239189_Ahmad Taslim Anugrah',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),  
    );  
  }
}

class _ShapeCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ShapeCard({
    required this.title, required this.subtitle,
    required this.icon, required this.color, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold, color: color)),
                    Text(subtitle, style: const TextStyle(
                        fontSize: 13, color: Colors.black54)),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: color, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}


//  SHARED WIDGETS
class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String label, hint;
  const _InputField({required this.controller, required this.label, required this.hint});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
        suffixText: 'cm',
      ),
    );
  }
}

class _ResultBox extends StatelessWidget {
  final String result;
  const _ResultBox({required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text('Hasil Volume',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          Text(result, style: const TextStyle(
              color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _CalculatorScaffold extends StatelessWidget {
  final String title, formula, description, result;
  final Color color;
  final List<Widget> inputs;
  final VoidCallback onCalculate, onReset;

  const _CalculatorScaffold({
    required this.title, required this.formula, required this.description,
    required this.result, required this.color, required this.inputs,
    required this.onCalculate, required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        backgroundColor: color,
        foregroundColor: Colors.white,
        title: Text('Volume $title',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.25)),
              ),
              child: Column(
                children: [
                  Text(formula, style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: color)),
                  const SizedBox(height: 8),
                  Text(description, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 13, color: Colors.black54)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Masukkan Data',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...inputs,
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onReset,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: onCalculate,
                    icon: const Icon(Icons.calculate_rounded),
                    label: const Text('Hitung Volume'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            _ResultBox(result: result),
          ],
        ),
      ),
    );
  }
}


//  KUBUS PAGE
class KubusPage extends StatefulWidget {
  const KubusPage({super.key});
  @override State<KubusPage> createState() => _KubusPageState();
}
class _KubusPageState extends State<KubusPage> {
  final _sCtrl = TextEditingController();
  String _result = '–';

  void _calc() {
    final s = double.tryParse(_sCtrl.text);
    if (s == null || s <= 0) { setState(() => _result = 'Input tidak valid'); return; }
    setState(() => _result = '${pow(s, 3).toStringAsFixed(2)} cm³');
  }
  void _reset() { _sCtrl.clear(); setState(() => _result = '–'); }

  @override
  Widget build(BuildContext context) => _CalculatorScaffold(
    title: 'Kubus', color: const Color(0xFF1565C0),
    formula: 'V = s³',
    description: 'Kubus adalah bangun ruang dengan enam sisi persegi yang identik.',
    inputs: [_InputField(controller: _sCtrl, label: 'Sisi (s)', hint: 'Panjang sisi kubus')],
    onCalculate: _calc, onReset: _reset, result: _result,
  );
}


//  TABUNG PAGE
class TabungPage extends StatefulWidget {
  const TabungPage({super.key});
  @override State<TabungPage> createState() => _TabungPageState();
}
class _TabungPageState extends State<TabungPage> {
  final _rCtrl = TextEditingController();
  final _tCtrl = TextEditingController();
  String _result = '–';

  void _calc() {
    final r = double.tryParse(_rCtrl.text);
    final t = double.tryParse(_tCtrl.text);
    if (r == null || t == null || r <= 0 || t <= 0) {
      setState(() => _result = 'Input tidak valid'); return;
    }
    setState(() => _result = '${(pi * pow(r, 2) * t).toStringAsFixed(2)} cm³');
  }
  void _reset() { _rCtrl.clear(); _tCtrl.clear(); setState(() => _result = '–'); }

  @override
  Widget build(BuildContext context) => _CalculatorScaffold(
    title: 'Tabung', color: const Color(0xFF2E7D32),
    formula: 'V = π × r² × t',
    description: 'Tabung memiliki dua lingkaran sejajar sebagai alas dan tutup.',
    inputs: [
      _InputField(controller: _rCtrl, label: 'Jari-jari (r)', hint: 'Jari-jari alas'),
      const SizedBox(height: 14),
      _InputField(controller: _tCtrl, label: 'Tinggi (t)', hint: 'Tinggi tabung'),
    ],
    onCalculate: _calc, onReset: _reset, result: _result,
  );
}


//  BOLA PAGE
class BolaPage extends StatefulWidget {
  const BolaPage({super.key});
  @override State<BolaPage> createState() => _BolaPageState();
}
class _BolaPageState extends State<BolaPage> {
  final _rCtrl = TextEditingController();
  String _result = '–';

  void _calc() {
    final r = double.tryParse(_rCtrl.text);
    if (r == null || r <= 0) { setState(() => _result = 'Input tidak valid'); return; }
    setState(() => _result = '${((4/3) * pi * pow(r, 3)).toStringAsFixed(2)} cm³');
  }
  void _reset() { _rCtrl.clear(); setState(() => _result = '–'); }

  @override
  Widget build(BuildContext context) => _CalculatorScaffold(
    title: 'Bola', color: const Color(0xFFC62828),
    formula: 'V = 4/3 × π × r³',
    description: 'Bola adalah bangun ruang dengan semua titik berjarak sama dari pusat.',
    inputs: [_InputField(controller: _rCtrl, label: 'Jari-jari (r)', hint: 'Jari-jari bola')],
    onCalculate: _calc, onReset: _reset, result: _result,
  );
}