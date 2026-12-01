import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int _counter = 0;
  int _target = 33;
  String _currentZikr = 'سُبْحَانَ ٱللَّهِ';

  final List<String> _adhkarList = [
    'سُبْحَانَ ٱللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'اللَّهُ أَكْبَرُ',
    'لَا إِلهَ إِلَّا اللَّهُ',
    'أَسْتَغْفِرُ اللَّهَ'
  ];

  void _incrementCounter() {
    setState(() {
      _counter++;
      if (_counter > _target) {
        _counter = 1;
      }
    });
    HapticFeedback.mediumImpact();
  }

  void _resetCounter() {
    setState(() => _counter = 0);
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المسبحة الإلكترونية'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: _currentZikr,
              items: _adhkarList.map((z) => DropdownMenuItem(value: z, child: Text(z, style: const TextStyle(fontSize: 18)))).toList(),
              onChanged: (val) => setState(() {
                _currentZikr = val!;
                _counter = 0;
              }),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: _incrementCounter,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F766E), Color(0xFF14B8A6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F766E).withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _currentZikr,
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$_counter / $_target',
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _resetCounter,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('إعادة ضبط'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                const SizedBox(width: 20),
                DropdownButton<int>(
                  value: _target,
                  items: [33, 99, 100, 500].map((t) => DropdownMenuItem(value: t, child: Text('الهدف: $t'))).toList(),
                  onChanged: (val) => setState(() => _target = val!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
