import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторная работа 3',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: FirstScreen(),
    );
  }
}

class FirstScreen extends StatefulWidget {
  @override
  _FirstScreenState createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isChecked = false;
  
  TextEditingController _controllerA = TextEditingController();
  TextEditingController _controllerB = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Лабораторная работа 3 - Оганесян Акоп Мушегович'), // 
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Калькулятор кубов суммы',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),
              
              Text(
                'Введите два числа для расчета (a + b)³:',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 30),
              
              // Поле ввода для числа A
              TextFormField(
                controller: _controllerA,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Число A',
                  hintText: 'Введите первое число',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.numbers),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Пожалуйста, введите число A';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Введите корректное число';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 20),
              
              // Поле ввода для числа B
              TextFormField(
                controller: _controllerB,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Число B',
                  hintText: 'Введите второе число',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.numbers),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Пожалуйста, введите число B';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Введите корректное число';
                  }
                  return null;
                },
              ),
              
              SizedBox(height: 30),
              
              // Чекбокс согласия
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: CheckboxListTile(
                  title: Text(
                    'Согласен на обработку персональных данных',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text('Это обязательное условие для расчета'),
                  value: _isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked = value ?? false;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: Colors.deepPurple,
                  checkColor: Colors.white,
                ),
              ),
              
              SizedBox(height: 40),
              
              // Кнопка расчета
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (_isChecked) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SecondScreen(
                              a: double.parse(_controllerA.text),
                              b: double.parse(_controllerB.text),
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Для продолжения необходимо согласие на обработку данных',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    'РАССЧИТАТЬ (a + b)³',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                ),
              ),
              
              Spacer(),
              
              // Информация о формуле
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.deepPurple.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Формула:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      '(a + b)³ = a³ + 3a²b + 3ab² + b³',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final double a;
  final double b;
  
  SecondScreen({required this.a, required this.b});
  
  // Функция для расчета куба суммы
  Map<String, double> calculateCubeSum() {
    double a3 = a * a * a;
    double b3 = b * b * b;
    double a2b = 3 * (a * a) * b;
    double ab2 = 3 * a * (b * b);
    double total = a3 + a2b + ab2 + b3;
    
    return {
      'a3': a3,
      'b3': b3,
      'a2b': a2b,
      'ab2': ab2,
      'total': total,
    };
  }

  @override
  Widget build(BuildContext context) {
    Map<String, double> results = calculateCubeSum();
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Результат расчета'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Расчет куба суммы',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            
            SizedBox(height: 20),
            
            Text(
              'Исходные данные:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            
            SizedBox(height: 10),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dataCard('A = $a', Colors.blue),
                SizedBox(width: 20),
                _dataCard('B = $b', Colors.green),
              ],
            ),
            
            SizedBox(height: 40),
            
            Text(
              'Подробный расчет:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            
            SizedBox(height: 20),
            
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F5), // Заменил Colors.grey[50]
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Color(0xFFE0E0E0)), // Заменил Colors.grey[300]
              ),
              child: Column(
                children: [
                  _calculationStep('a³', '${a} × ${a} × ${a}', results['a3']!.toStringAsFixed(2)),
                  _calculationStep('b³', '${b} × ${b} × ${b}', results['b3']!.toStringAsFixed(2)),
                  _calculationStep('3a²b', '3 × (${a}²) × ${b}', results['a2b']!.toStringAsFixed(2)),
                  _calculationStep('3ab²', '3 × ${a} × (${b}²)', results['ab2']!.toStringAsFixed(2)),
                ],
              ),
            ),
            
            SizedBox(height: 30),
            
            Divider(thickness: 2),
            
            SizedBox(height: 20),
            
            // Итоговый результат
            Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.deepPurple, Colors.purple],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.4),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'ИТОГОВЫЙ РЕЗУЛЬТАТ',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  
                  SizedBox(height: 15),
                  
                  Text(
                    '($a + $b)³ =',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  
                  SizedBox(height: 10),
                  
                  Text(
                    results['total']!.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 30),
            
            // Формула
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xFFFFF8E1), // Заменил Colors.amber[50]
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.amber),
              ),
              child: Column(
                children: [
                  Text(
                    'Использованная формула:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF57C00), // Заменил Colors.amber[900]
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '(a + b)³ = a³ + 3a²b + 3ab² + b³',
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Monospace',
                      color: Color(0xFFF57C00), // Заменил Colors.amber[900]
                    ),
                  ),
                  Text(
                    '${a}³ + 3×${a}²×${b} + 3×${a}×${b}² + ${b}³',
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Monospace',
                      color: Colors.amber[700]!,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 40),
            
            // Кнопка возврата
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, size: 20),
                label: Text('ВЕРНУТЬСЯ НА ГЛАВНЫЙ ЭКРАН'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFEEEEEE), // Заменил Colors.grey[200]
                  foregroundColor: Colors.black87,
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Вспомогательный виджет для карточки с данными
  Widget _dataCard(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
  
  // Вспомогательный виджет для шага расчета
  Widget _calculationStep(String formula, String explanation, String result) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formula,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                explanation,
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF757575), // Заменили Colors.grey[600]
                ),
              ),
            ],
          ),
          Text(
            result,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}