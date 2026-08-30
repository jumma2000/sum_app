import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيقي المتكامل',
      debugShowCheckedModeBanner: false,
      // ضمان اتجاه التطبيق بالكامل من اليمين ليسار للغة العربية
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainLayoutPage(),
    );
  }
}

// الصفحة الرئيسية التي تحتوي على هيكل الموبايل (إطار يحيط بالتطبيق)
class MainLayoutPage extends StatefulWidget {
  const MainLayoutPage({super.key});

  @override
  State<MainLayoutPage> createState() => _MainLayoutPageState();
}

class _MainLayoutPageState extends State<MainLayoutPage> {
  int _currentIndex = 0;

  // قائمة الصفحات التي سيتنقل بينها المستخدم
  final List<Widget> _pages = [
    const HomePage(),
    const CalculatorPage(),
    const AboutPage(),
    const ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          // محاكاة شكل شاشة الموبايل داخل متصفح الكمبيوتر
          width: 400,
          height: 750,
          decoration: BoxDecoration(
            color: const Color(0xFF121212),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.deepPurple, width: 4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: Scaffold(
              appBar: AppBar(
                title: const Text('تطبيقنا الجميل'),
                centerTitle: true,
                backgroundColor: Colors.deepPurple[800],
              ),
              // القائمة الجانبية (دراور) تفتح من اليمين
              drawer: Drawer(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    const DrawerHeader(
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.phone_android, size: 40, color: Colors.white),
                          SizedBox(height: 10),
                          Text(
                            'قائمة التنقل',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.home),
                      title: const Text('الرئيسية'),
                      onTap: () {
                        setState(() => _currentIndex = 0);
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.calculate),
                      title: const Text('حاسبة الجمع'),
                      onTap: () {
                        setState(() => _currentIndex = 1);
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.info),
                      title: const Text('حول المشروع'),
                      onTap: () {
                        setState(() => _currentIndex = 2);
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.contact_mail),
                      title: const Text('اتصل بنا'),
                      onTap: () {
                        setState(() => _currentIndex = 3);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
              // عرض الصفحة الحالية حسب اختيار المستخدم
              body: _pages[_currentIndex],
              // الفوتر (التذييل) السفلي
              bottomNavigationBar: Container(
                padding: const EdgeInsets.all(10),
                color: Colors.black45,
                child: const Text(
                  'جميع الحقوق محفوظة © 2026',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 1. الصفحة الرئيسية
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, size: 60, color: Colors.amber),
            SizedBox(height: 20),
            Text(
              'أهلاً بك في التطبيق التعليمي!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              'اختر من القائمة الجانبية لاستعراض الأقسام المختلفة.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// 2. صفحة الحاسبة (التي عملناها سابقاً)
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  double _num1 = 0;
  double _num2 = 0;
  double _sum = 0;
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  void _calculateSum() {
    setState(() {
      _sum = _num1 + _num2;
    });
  }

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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('حاسبة جمع عددين', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            controller: _controller1,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(labelText: 'أدخل العدد الأول', border: OutlineInputBorder()),
            keyboardType: TextInputType.number,
            onChanged: (val) => setState(() => _num1 = double.tryParse(val) ?? 0),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _controller2,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(labelText: 'أدخل العدد الثاني', border: OutlineInputBorder()),
            keyboardType: TextInputType.number,
            onChanged: (val) => setState(() => _num2 = double.tryParse(val) ?? 0),
          ),
          const SizedBox(height: 20),
          Text('المجموع = $_sum', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _calculateSum,
            icon: const Icon(Icons.add),
            label: const Text('احسب'),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _resetApp,
            icon: const Icon(Icons.refresh),
            label: const Text('تصفير'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700]),
          ),
        ],
      ),
    );
  }
}

// 3. صفحة حول المشروع
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Text(
          'هذا التطبيق تم تطويره كنموذج تدريبي احترافي باستخدام فلاتر (Flutter Web)، ويدعم القوائم والاتجاه العربي بالكامل.',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}


// 4. صفحة اتصل بنا (محدثة بمعلوماتك الشخصية)
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Icon(Icons.person_pin, size: 60, color: Colors.deepPurple),
          ),
          SizedBox(height: 20),
          Text(
            'معلومات التواصل:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurpleAccent),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Icon(Icons.person, size: 22, color: Colors.grey),
              SizedBox(width: 10),
              Text('الاسم: جمعة ضو', style: TextStyle(fontSize: 16)),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.phone, size: 22, color: Colors.grey),
              SizedBox(width: 10),
              Text('رقم الهاتف: 0911313949', style: TextStyle(fontSize: 16)),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.location_on, size: 22, color: Colors.grey),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'العنوان: طريق المشتل - قرب مصنع النجمة',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}