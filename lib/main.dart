import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'برنامج جمع عددين',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const AddNumbersPage(title: 'حاسبة جمع عددين'),
    );
  }
}

class AddNumbersPage extends StatefulWidget {
  final String title;
  const AddNumbersPage({super.key, required this.title});

  @override
  State<AddNumbersPage> createState() => _AddNumbersPageState();
}

class _AddNumbersPageState extends State<AddNumbersPage> {
  // صناديق تخزين الأرقام والناتج
  double _num1 = 0;
  double _num2 = 0;
  double _sum = 0;

  // متحكمات لمربعات النص عشان نقدروا نمسحوا اللي مكتوب فيها
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  // دالة الحساب (جمع الرقمين)
  void _calculateSum() {
    setState(() {
      _sum = _num1 + _num2;
    });
  }

  // دالة تصفير البيانات (بديل الخروج للويب)
  void _resetApp() {
    setState(() {
      _num1 = 0;
      _num2 = 0;
      _sum = 0;
      _controller1.clear();
      _controller2.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // مربع كتابة العدد الأول
              SizedBox(
                width: 350,
                child: TextField(
                  controller: _controller1,
                  decoration: const InputDecoration(
                    labelText: 'أدخل العدد الأول',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    setState(() {
                      _num1 = double.tryParse(value) ?? 0;
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),
              // مربع كتابة العدد الثاني
              SizedBox(
                width: 350,
                child: TextField(
                  controller: _controller2,
                  decoration: const InputDecoration(
                    labelText: 'أدخل العدد الثاني',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    setState(() {
                      _num2 = double.tryParse(value) ?? 0;
                    });
                  },
                ),
              ),
              const SizedBox(height: 30),
              // عرض الناتج
              Text(
                'المجموع = $_sum',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // زر الحساب
              ElevatedButton.icon(
                onPressed: _calculateSum,
                icon: const Icon(Icons.add),
                label: const Text('احسب المجموع'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
              ),
              const SizedBox(height: 15),
              // زر التصفير (بديل الخروج)
              ElevatedButton.icon(
                onPressed: _resetApp,
                icon: const Icon(Icons.refresh),
                label: const Text('تصفير الحقول'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[700],
                  minimumSize: const Size(200, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}