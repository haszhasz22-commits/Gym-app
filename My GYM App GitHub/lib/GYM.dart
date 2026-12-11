import 'dart:convert';
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const FitLogApp());

const appName = 'لا لتخاذل';

const ink = Color(0xFFF7F5EF);
const green = Color(0xFFD4AF37);
const paleGreen = Color(0xFF332B16);
const canvas = Color(0xFF101010);

class FitLogApp extends StatelessWidget {
  const FitLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
            seedColor: green, brightness: Brightness.dark, primary: green),
        appBarTheme: const AppBarTheme(
          backgroundColor: canvas,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF1D1D1D),
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          margin: EdgeInsets.zero,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF272727),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const Directionality(
          textDirection: TextDirection.rtl, child: StartupGate()),
    );
  }
}

class StartupGate extends StatefulWidget {
  const StartupGate({super.key});

  @override
  State<StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<StartupGate> {
  bool _showHome = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 2350), () {
      if (mounted) setState(() => _showHome = true);
    });
  }

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.985, end: 1).animate(animation),
            child: child,
          ),
        ),
        child: _showHome
            ? const FitLogHome(key: ValueKey('home'))
            : const BrandSplash(key: ValueKey('brand-splash')),
      );
}

class BrandSplash extends StatefulWidget {
  const BrandSplash({super.key});

  @override
  State<BrandSplash> createState() => _BrandSplashState();
}

class _BrandSplashState extends State<BrandSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1550),
  )..forward();

  late final Animation<double> _entrance = CurvedAnimation(
    parent: _intro,
    curve: Curves.easeOutBack,
  );

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: canvas,
        body: Center(
          child: FadeTransition(
            opacity: CurvedAnimation(parent: _intro, curve: Curves.easeOut),
            child: ScaleTransition(
              scale: _entrance,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _intro,
                    builder: (context, child) => SizedBox(
                      width: 190,
                      height: 190,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size.square(184),
                            painter: _LogoOrbitPainter(_intro.value),
                          ),
                          Container(
                            width: 146,
                            height: 146,
                            decoration: BoxDecoration(
                              color: const Color(0xFF171717),
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: const Color(0xFF55451F), width: 1.5),
                              boxShadow: [
                                BoxShadow(
                                  color: green.withOpacity(0.14),
                                  blurRadius: 32,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(Icons.fitness_center_rounded,
                                color: green, size: 67),
                          ),
                          Positioned(
                            bottom: 24,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: green,
                                shape: BoxShape.circle,
                                border: Border.all(color: canvas, width: 3),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    appName,
                    style: TextStyle(
                      color: ink,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 11),
                  Container(
                    width: 80,
                    height: 3,
                    decoration: BoxDecoration(
                      color: green,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'التزامك يصنع الفرق',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _LogoOrbitPainter extends CustomPainter {
  const _LogoOrbitPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: size.width * 0.47);
    canvas.drawCircle(
      center,
      size.width * 0.47,
      Paint()
        ..color = const Color(0xFF514322)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 1.58 * progress,
      false,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFFE8A0), Color(0xFFD4AF37), Color(0xFF8F6A19)],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _LogoOrbitPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class Food {
  const Food(this.name, this.calories, this.protein, this.carbs, this.fat,
      {this.brand, this.source, this.code});
  final String name;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final String? brand;
  final String? source;
  final String? code;

  Map<String, dynamic> toJson() => {
        'name': name,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'brand': brand,
        'source': source,
        'code': code,
      };

  factory Food.fromJson(Map<String, dynamic> json) => Food(
        json['name'] as String,
        (json['calories'] as num).toDouble(),
        (json['protein'] as num).toDouble(),
        (json['carbs'] as num).toDouble(),
        (json['fat'] as num).toDouble(),
        brand: json['brand'] as String?,
        source: json['source'] as String?,
        code: json['code'] as String?,
      );

  static const catalog = <Food>[
    Food('صدر دجاج مطهو', 165, 31, 0, 3.6),
    Food('أرز أبيض مطهو', 130, 2.7, 28.2, 0.3),
    Food('بيض كامل', 155, 13, 1.1, 11),
    Food('شوفان', 389, 16.9, 66.3, 6.9),
    Food('موز', 89, 1.1, 22.8, 0.3),
    Food('زبادي يوناني', 59, 10, 3.6, 0.4),
    Food('خبز عربي', 275, 9, 55, 1.2),
    Food('بطاطس مسلوقة', 87, 1.9, 20.1, 0.1),
    Food('سلمون مطهو', 206, 22, 0, 12),
    Food('تفاح', 52, 0.3, 13.8, 0.2),
    Food('لحم بقري قليل الدهن مطهو', 217, 26, 0, 12),
    Food('تونة بالماء مصفاة', 116, 25.5, 0, 0.8),
    Food('عدس مطهو', 116, 9, 20, 0.4),
    Food('حمص مطهو', 164, 8.9, 27.4, 2.6),
    Food('فاصوليا مطهوة', 127, 8.7, 22.8, 0.5),
    Food('بطاطا حلوة مخبوزة', 90, 2, 20.7, 0.2),
    Food('أفوكادو', 160, 2, 8.5, 14.7),
    Food('لوز', 579, 21.2, 21.6, 49.9),
    Food('زبدة الفول السوداني', 588, 25, 20, 50),
    Food('حليب كامل الدسم', 61, 3.2, 4.8, 3.3),
    Food('حليب قليل الدسم', 42, 3.4, 5, 0.9),
    Food('جبن قريش', 98, 11.1, 3.4, 4.3),
    Food('خيار', 15, 0.7, 3.6, 0.1),
    Food('طماطم', 18, 0.9, 3.9, 0.2),
    Food('تمر', 282, 2.5, 75, 0.4),
    Food('زيت زيتون', 884, 0, 0, 100),
    Food('مكرونة مطهوة', 158, 5.8, 30.9, 0.9),
    Food('خبز توست أبيض', 266, 8.9, 49, 3.2),
    Food('جبن شيدر', 403, 24.9, 1.3, 33.1),
    Food('بروكلي مطهو', 35, 2.4, 7.2, 0.4),
    Food('برتقال', 47, 0.9, 11.8, 0.1),
    Food('فراولة', 32, 0.7, 7.7, 0.3),
    Food('روبيان مطهو', 99, 24, 0.2, 0.3),
    Food('كبسة دجاج سعودية', 187, 8.4, 25.0, 5.6,
        source: 'جداول تراكيب الأغذية السعودي - الهيئة العامة للغذاء والدواء'),
    Food('كبسة لحم سعودية', 158, 4.7, 20.0, 6.1,
        source: 'جداول تراكيب الأغذية السعودي - الهيئة العامة للغذاء والدواء'),
  ];
}

Food? _foodFromOpenFoodFacts(Map<String, dynamic> product) {
  final nutriments = product['nutriments'];
  if (nutriments is! Map) return null;

  double? number(String key) {
    final value = nutriments[key];
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  final name = [
    product['product_name_ar'],
    product['product_name'],
    product['generic_name'],
  ].whereType<String>().map((value) => value.trim()).firstWhere(
        (value) => value.isNotEmpty,
        orElse: () => '',
      );
  if (name.isEmpty) return null;

  // Search results can contain serving values alongside per-100 g values.
  // Only use normalized per-100 g fields so quantity calculations stay valid.
  var calories = number('energy-kcal_100g');
  if (calories == null) {
    final energyKj = number('energy_100g');
    if (energyKj != null) calories = energyKj / 4.184;
  }
  if (calories == null || calories < 0) return null;

  final protein = number('proteins_100g');
  final carbs = number('carbohydrates_100g');
  final fat = number('fat_100g');
  if (protein == null || carbs == null || fat == null) return null;
  final rawBrand = product['brands'];
  final brand = rawBrand is String && rawBrand.trim().isNotEmpty
      ? rawBrand.split(',').first.trim()
      : null;
  final code = product['code']?.toString();
  final displayName = brand == null ? name : '$name — $brand';

  return Food(displayName, calories, protein, carbs, fat,
      brand: brand, source: 'Open Food Facts', code: code);
}

class MealEntry {
  MealEntry(
      {required this.id,
      required this.food,
      required this.grams,
      required this.date});
  final String id;
  final String food;
  final double grams;
  final String date;

  Map<String, dynamic> toJson() =>
      {'id': id, 'food': food, 'grams': grams, 'date': date};
  factory MealEntry.fromJson(Map<String, dynamic> json) => MealEntry(
        id: json['id'] as String,
        food: json['food'] as String,
        grams: (json['grams'] as num).toDouble(),
        date: json['date'] as String,
      );
}

class WorkoutSetEntry {
  const WorkoutSetEntry({required this.weight, required this.reps});

  final double weight;
  final int reps;

  Map<String, dynamic> toJson() => {'weight': weight, 'reps': reps};

  factory WorkoutSetEntry.fromJson(Map<String, dynamic> json) =>
      WorkoutSetEntry(
        weight: (json['weight'] as num).toDouble(),
        reps: (json['reps'] as num).toInt(),
      );
}

class WorkoutEntry {
  WorkoutEntry({
    required this.id,
    required this.exercise,
    required this.setDetails,
    required this.date,
  });

  final String id;
  final String exercise;
  final List<WorkoutSetEntry> setDetails;
  final String date;

  int get sets => setDetails.length;

  Map<String, dynamic> toJson() => {
        'id': id,
        'exercise': exercise,
        'setDetails': setDetails.map((set) => set.toJson()).toList(),
        'date': date,
      };

  factory WorkoutEntry.fromJson(Map<String, dynamic> json) {
    final storedSets = json['setDetails'];
    final List<WorkoutSetEntry> setDetails;
    if (storedSets is List) {
      setDetails = storedSets
          .map((set) =>
              WorkoutSetEntry.fromJson(Map<String, dynamic>.from(set as Map)))
          .toList();
    } else {
      // Convert entries saved by the earlier version, which used one weight
      // and rep count for every round.
      final oldWeight = (json['weight'] as num).toDouble();
      final oldReps = (json['reps'] as num).toInt();
      final oldSetCount = (json['sets'] as num).toInt();
      setDetails = List.generate(
        oldSetCount,
        (_) => WorkoutSetEntry(weight: oldWeight, reps: oldReps),
      );
    }

    return WorkoutEntry(
      id: json['id'] as String,
      exercise: json['exercise'] as String,
      setDetails: setDetails,
      date: json['date'] as String,
    );
  }
}

class FitLogHome extends StatefulWidget {
  const FitLogHome({super.key});
  @override
  State<FitLogHome> createState() => _FitLogHomeState();
}

class _FitLogHomeState extends State<FitLogHome> {
  int _tab = 0;
  bool _loading = true;
  List<MealEntry> _meals = [];
  List<WorkoutEntry> _workouts = [];
  List<Food> _customFoods = [];
  int _age = 30;
  String _gender = 'male';
  String _activityLevel = 'moderate';
  String _goalType = 'maintenance';
  int? _manualCalories;

  double get _bmr => _gender == 'male'
      ? (10 * _weightKg) + (6.25 * _heightCm) - (5 * _age) + 5
      : (10 * _weightKg) + (6.25 * _heightCm) - (5 * _age) - 161;
  double get _activityMultiplier => _activityLevel == 'sedentary'
      ? 1.2
      : _activityLevel == 'light'
          ? 1.375
          : _activityLevel == 'active'
              ? 1.55
              : _activityLevel == 'veryActive'
                  ? 1.725
                  : _activityLevel == 'athlete'
                      ? 1.9
                      : 1.55;
  int get _maintenanceCalories => (_bmr * _activityMultiplier).round();
  int get _bulkCalories => _maintenanceCalories + 250;
  int get _cutCalories =>
      (_maintenanceCalories - 500).clamp(1000, 10000).toInt();
  int get _calorieGoal =>
      _manualCalories ??
      (_goalType == 'bulk'
          ? _bulkCalories
          : _goalType == 'cut'
              ? _cutCalories
              : _maintenanceCalories);
  double _weightKg = 70;
  double _heightCm = 170;

  double get _proteinGoal => _weightKg * 2;
  double get _fatGoal => _weightKg * 0.8;
  double get _carbGoal =>
      (_calorieGoal - (_proteinGoal * 4) - (_fatGoal * 9))
          .clamp(0, double.infinity) /
      4;

  String get _today => _dateKey(DateTime.now());
  List<MealEntry> get _todayMeals =>
      _meals.where((e) => e.date == _today).toList();
  List<WorkoutEntry> get _todayWorkouts =>
      _workouts.where((e) => e.date == _today).toList();
  double _macro(String key) => _todayMeals.fold<double>(0, (sum, entry) {
        final food = _foodFor(entry.food);
        if (food == null) return sum;
        final value = key == 'calories'
            ? food.calories
            : key == 'protein'
                ? food.protein
                : key == 'carbs'
                    ? food.carbs
                    : food.fat;
        return sum + value * entry.grams / 100;
      });

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final mealsRaw = prefs.getString('meals') ?? '[]';
    final workoutsRaw = prefs.getString('workouts') ?? '[]';
    final foodsRaw = prefs.getString('customFoods') ?? '[]';
    try {
      _meals = (jsonDecode(mealsRaw) as List)
          .map((e) => MealEntry.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      _workouts = (jsonDecode(workoutsRaw) as List)
          .map((e) => WorkoutEntry.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      _meals = [];
      _workouts = [];
    }
    try {
      _customFoods = (jsonDecode(foodsRaw) as List)
          .map((e) => Food.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (_) {
      _customFoods = [];
    }
    _age = prefs.getInt('age') ?? 30;
    _gender = prefs.getString('gender') ?? 'male';
    _activityLevel = prefs.getString('activityLevel') ?? 'moderate';
    _goalType = prefs.getString('goalType') ?? 'maintenance';
    _manualCalories = prefs.getInt('manualCalories');
    _weightKg = prefs.getDouble('weightKg') ?? 70;
    _heightCm = prefs.getDouble('heightCm') ?? 170;
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'meals', jsonEncode(_meals.map((e) => e.toJson()).toList()));
    await prefs.setString(
        'workouts', jsonEncode(_workouts.map((e) => e.toJson()).toList()));
    await prefs.setString('customFoods',
        jsonEncode(_customFoods.map((e) => e.toJson()).toList()));
    await prefs.setInt('age', _age);
    await prefs.setString('gender', _gender);
    await prefs.setString('activityLevel', _activityLevel);
    await prefs.setString('goalType', _goalType);
    if (_manualCalories == null) {
      await prefs.remove('manualCalories');
    } else {
      await prefs.setInt('manualCalories', _manualCalories!);
    }
    await prefs.setDouble('weightKg', _weightKg);
    await prefs.setDouble('heightCm', _heightCm);
  }

  Future<void> _addMeal(Food food, double grams) async {
    setState(() {
      // Keep selected online nutrition values on this device so meal history
      // remains accurate even when the product API is unavailable later.
      if (food.source == 'Open Food Facts' &&
          !_customFoods.any((saved) =>
              (food.code != null && saved.code == food.code) ||
              saved.name == food.name)) {
        _customFoods.add(food);
      }
      _meals.insert(
          0,
          MealEntry(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            food: food.name,
            grams: grams,
            date: _today,
          ));
    });
    await _save();
  }

  Future<void> _addWorkout(
      String exercise, List<WorkoutSetEntry> setDetails) async {
    setState(() => _workouts.insert(
        0,
        WorkoutEntry(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          exercise: exercise,
          setDetails: setDetails,
          date: _today,
        )));
    await _save();
  }

  Future<void> _removeMeal(String id) async {
    setState(() => _meals.removeWhere((e) => e.id == id));
    await _save();
  }

  Future<void> _removeWorkout(String id) async {
    setState(() => _workouts.removeWhere((e) => e.id == id));
    await _save();
  }

  Food? _foodFor(String name) {
    for (final food in Food.catalog) {
      if (food.name == name) return food;
    }
    for (final food in _customFoods) {
      if (food.name == name) return food;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboard(),
      _nutritionPage(),
      _workoutPage(),
      _progressPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text(appName,
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21)),
          Text(
              _tab == 0
                  ? 'خطوة صغيرة كل يوم'
                  : ['', 'التغذية', 'التمارين', 'التقدم'][_tab],
              style: TextStyle(fontSize: 12, color: Colors.white70)),
        ]),
        actions: [
          IconButton(
              tooltip: 'الأهداف',
              onPressed: _editGoals,
              icon: const Icon(Icons.tune_rounded))
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.025),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey<int>(_tab),
                  child: pages[_tab],
                ),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.grid_view_rounded), label: 'ملخص'),
          NavigationDestination(
              icon: Icon(Icons.restaurant_rounded), label: 'التغذية'),
          NavigationDestination(
              icon: Icon(Icons.fitness_center_rounded), label: 'التمرين'),
          NavigationDestination(
              icon: Icon(Icons.insights_rounded), label: 'التقدم'),
        ],
      ),
    );
  }

  Widget _dashboard() =>
      ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [
        _greeting(),
        const SizedBox(height: 18),
        _calorieCard(),
        const SizedBox(height: 14),
        _macroCard(),
        const SizedBox(height: 14),
        _sectionTitle('تمرين اليوم',
            action: 'عرض الكل', onTap: () => setState(() => _tab = 2)),
        const SizedBox(height: 10),
        if (_todayWorkouts.isEmpty)
          _emptyCard(Icons.fitness_center_rounded, 'ما سجلت تمرين اليوم',
              'سجل أول تمرين وتابع أوزانك')
        else
          ..._todayWorkouts.take(3).map(_workoutTile),
        const SizedBox(height: 14),
        _sectionTitle('وجبات اليوم',
            action: 'عرض الكل', onTap: () => setState(() => _tab = 1)),
        const SizedBox(height: 10),
        if (_todayMeals.isEmpty)
          _emptyCard(Icons.restaurant_rounded, 'سجل أول وجبة',
              'أدخل الكمية وسنحسب قيمها الغذائية')
        else
          ..._todayMeals.take(3).map(_mealTile),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
              child: _quickAction(Icons.add_circle_outline, 'إضافة وجبة',
                  () => setState(() => _tab = 1))),
          const SizedBox(width: 10),
          Expanded(
              child: _quickAction(Icons.add_circle_outline, 'تسجيل تمرين',
                  () => setState(() => _tab = 2))),
        ]),
      ]);

  Widget _greeting() {
    final now = DateTime.now();
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر'
    ];
    return Row(children: [
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('أهلًا بك 👋',
            style: TextStyle(
                color: Color.fromARGB(255, 240, 240, 240), fontSize: 14)),
        const SizedBox(height: 3),
        Text('${now.day} ${months[now.month - 1]}',
            style: const TextStyle(
                fontSize: 25, fontWeight: FontWeight.w800, color: ink)),
      ])),
      Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
              color: paleGreen, borderRadius: BorderRadius.circular(16)),
          child: const Icon(Icons.bolt_rounded, color: green, size: 27)),
    ]);
  }

  Widget _calorieCard() {
    final eaten = _macro('calories');
    final left = (_calorieGoal - eaten).round();
    return Card(
        child: Padding(
            padding: const EdgeInsets.all(19),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Expanded(
                    child: Text('السعرات اليوم',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16))),
                _pill('الهدف $_calorieGoal'),
              ]),
              const SizedBox(height: 18),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: eaten),
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) => Text(
                          value.round().toString(),
                          style: const TextStyle(
                              fontSize: 37,
                              height: 1,
                              fontWeight: FontWeight.w800,
                              color: green),
                        )),
                const Padding(
                    padding: EdgeInsets.only(bottom: 4, right: 5),
                    child: Text('سعرة مستهلكة',
                        style: TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255)))),
                const Spacer(),
                Text('${left > 0 ? left : 0} متبقي',
                    style: TextStyle(
                        color: left < 0
                            ? Colors.red
                            : Color.fromARGB(255, 245, 242, 242),
                        fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 14),
              _bar(eaten, _calorieGoal.toDouble(), green, height: 9),
              const SizedBox(height: 8),
              Text(
                  eaten > _calorieGoal
                      ? 'تجاوزت هدفك اليومي بـ ${(eaten - _calorieGoal).round()} سعرة'
                      : 'استمر بتسجيل وجباتك لمتابعة يومك',
                  style: TextStyle(
                      fontSize: 12, color: Color.fromARGB(255, 248, 246, 246))),
            ])));
  }

  Widget _macroCard() => Card(
      child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(children: [
            _macroRow('البروتين', _macro('protein'), _proteinGoal,
                const Color(0xFF3977D5)),
            const SizedBox(height: 16),
            _macroRow('الكربوهيدرات', _macro('carbs'), _carbGoal,
                const Color(0xFFE2A63B)),
            const SizedBox(height: 16),
            _macroRow(
                'الدهون', _macro('fat'), _fatGoal, const Color(0xFFD66D68)),
          ])));

  Widget _macroRow(String title, double amount, double target, Color color) =>
      Column(children: [
        Row(children: [
          Expanded(
              child: Text(title,
                  style: const TextStyle(fontWeight: FontWeight.w600))),
          Text('${amount.round()} / ${target.round()} غ',
              style: TextStyle(
                  color: Color.fromARGB(255, 242, 240, 240), fontSize: 12))
        ]),
        const SizedBox(height: 8),
        _bar(amount, target, color, height: 7),
      ]);

  Widget _nutritionPage() =>
      ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [
        _calorieCard(),
        const SizedBox(height: 14),
        _macroCard(),
        const SizedBox(height: 22),
        _sectionTitle('وجبات اليوم'),
        const SizedBox(height: 10),
        if (_todayMeals.isEmpty)
          _emptyCard(Icons.restaurant_menu, 'لا توجد وجبات مسجلة',
              'أضف طعامًا وسنحسب السعرات والماكروز')
        else
          ..._todayMeals.map(_mealTile),
        const SizedBox(height: 14),
        ElevatedButton.icon(
            onPressed: _chooseFood,
            icon: const Icon(Icons.add),
            label: const Text('إضافة طعام')),
        const SizedBox(height: 20),
        Text('القيم في القائمة تقديرية لكل 100 غرام. راجع ملصق المنتج للدقة.',
            style: TextStyle(
                color: Color.fromARGB(255, 253, 252, 252), fontSize: 12)),
      ]);

  Widget _workoutPage() =>
      ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [
        Card(
            child: Padding(
                padding: const EdgeInsets.all(19),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('تمرينك يبدأ بخطوة',
                          style: TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 19)),
                      const SizedBox(height: 6),
                      Text('سجل التمرين والوزن والتكرارات لكل حركة.',
                          style: TextStyle(
                              color: Color.fromARGB(255, 254, 253, 253))),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                          onPressed: _addWorkoutDialog,
                          icon: const Icon(Icons.add),
                          label: const Text('تسجيل تمرين')),
                    ]))),
        const SizedBox(height: 20),
        _sectionTitle('تمارين اليوم'),
        const SizedBox(height: 10),
        if (_todayWorkouts.isEmpty)
          _emptyCard(Icons.fitness_center, 'لا توجد تمارين اليوم',
              'استخدم الزر أعلاه لتسجيل أول تمرين')
        else
          ..._todayWorkouts.map(_workoutTile),
        const SizedBox(height: 20),
        _sectionTitle('السجل السابق'),
        const SizedBox(height: 10),
        if (_workouts.where((e) => e.date != _today).isEmpty)
          _emptyCard(Icons.history_rounded, 'سجلك يبدأ من هنا',
              'ستظهر هنا تمارين الأيام السابقة')
        else
          ..._workouts
              .where((e) => e.date != _today)
              .take(20)
              .map(_workoutTile),
      ]);

  Widget _progressPage() {
    final days =
        List.generate(7, (i) => DateTime.now().subtract(Duration(days: 6 - i)));
    final bars = days.map((day) {
      final count = _workouts.where((e) => e.date == _dateKey(day)).length;
      return count.toDouble();
    }).toList();
    return ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Card(
              child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('نشاط التمارين',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 5),
                        Text('آخر 7 أيام',
                            style: TextStyle(
                                color: Color.fromARGB(255, 245, 243, 243),
                                fontSize: 12)),
                        const SizedBox(height: 18),
                        SizedBox(
                            height: 135,
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: List.generate(7, (i) {
                                  final h = bars[i] == 0
                                      ? 8.0
                                      : (22.0 + bars[i] * 22)
                                          .clamp(22.0, 105.0)
                                          .toDouble();
                                  const labels = [
                                    'اث',
                                    'ثل',
                                    'أر',
                                    'خم',
                                    'جم',
                                    'سب',
                                    'أح'
                                  ];
                                  return Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                            width: 24,
                                            height: h,
                                            decoration: BoxDecoration(
                                                color: bars[i] == 0
                                                    ? const Color(0xFF353535)
                                                    : green,
                                                borderRadius:
                                                    BorderRadius.circular(9))),
                                        const SizedBox(height: 8),
                                        Text(labels[days[i].weekday - 1],
                                            style: TextStyle(
                                                color: Color.fromARGB(
                                                    255, 252, 250, 250),
                                                fontSize: 11)),
                                      ]);
                                }))),
                      ]))),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
                child: _statCard('إجمالي التمارين', '${_workouts.length}',
                    Icons.fitness_center_rounded)),
            const SizedBox(width: 10),
            Expanded(
                child: _statCard('وجبات مسجلة', '${_meals.length}',
                    Icons.restaurant_rounded)),
          ]),
          const SizedBox(height: 18),
          Card(
              child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Row(children: [
                    Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                            color: paleGreen,
                            borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.tips_and_updates_outlined,
                            color: green)),
                    const SizedBox(width: 12),
                    const Expanded(
                        child: Text(
                            'تسجل بياناتك على هذا الجهاز، وتبقى محفوظة بعد إغلاق التطبيق.',
                            style: TextStyle(height: 1.4))),
                  ]))),
        ]);
  }

  Widget _mealTile(MealEntry entry) {
    final food = _foodFor(entry.food);
    final kcal = food == null ? 0.0 : food.calories * entry.grams / 100;
    final protein = food == null ? 0.0 : food.protein * entry.grams / 100;
    return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Card(
            child: ListTile(
          leading: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: paleGreen, borderRadius: BorderRadius.circular(13)),
              child: const Icon(Icons.restaurant_rounded,
                  color: Color.fromARGB(255, 215, 157, 9))),
          title: Text(entry.food,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle:
              Text('${_nice(entry.grams)} غ · ${_nice(protein)} غ بروتين'),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('${kcal.round()} سعرة',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            IconButton(
                tooltip: 'حذف',
                onPressed: () => _removeMeal(entry.id),
                icon: Icon(Icons.close,
                    size: 19, color: Color.fromARGB(255, 247, 244, 244)))
          ]),
        )));
  }

  Widget _workoutTile(WorkoutEntry entry) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
          child: ListTile(
        leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: paleGreen, borderRadius: BorderRadius.circular(13)),
            child: const Icon(Icons.fitness_center_rounded, color: green)),
        title: Text(entry.exercise,
            style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(entry.setDetails
            .asMap()
            .entries
            .map((item) =>
                'ج${item.key + 1}: ${_nice(item.value.weight)} كغ × ${item.value.reps}')
            .join(' · ')),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          IconButton(
              tooltip: 'حذف',
              onPressed: () => _removeWorkout(entry.id),
              icon: Icon(Icons.close,
                  size: 19, color: Color.fromARGB(255, 250, 247, 247)))
        ]),
      )));

  Widget _sectionTitle(String title, {String? action, VoidCallback? onTap}) =>
      Row(children: [
        Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w800, color: ink))),
        if (action != null) TextButton(onPressed: onTap, child: Text(action)),
      ]);

  Widget _emptyCard(IconData icon, String title, String subtitle) => Card(
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 21, horizontal: 16),
          child: Row(children: [
            Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: paleGreen, borderRadius: BorderRadius.circular(15)),
                child: Icon(icon, color: green)),
            const SizedBox(width: 13),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(subtitle,
                      style: TextStyle(
                          color: Color.fromARGB(255, 233, 231, 231),
                          fontSize: 12)),
                ])),
          ])));

  Widget _quickAction(IconData icon, String text, VoidCallback action) =>
      OutlinedButton.icon(
        onPressed: action,
        icon: Icon(icon, size: 19),
        label: Text(text, overflow: TextOverflow.ellipsis),
        style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 13),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15))),
      );

  Widget _pill(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: paleGreen, borderRadius: BorderRadius.circular(30)),
      child: Text(text,
          style: const TextStyle(
              color: green, fontWeight: FontWeight.w700, fontSize: 11)));

  Widget _bar(double value, double target, Color color, {double height = 8}) {
    final progress =
        target <= 0 ? 0.0 : (value / target).clamp(0.0, 1.0).toDouble();
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: progress),
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
        builder: (context, animatedProgress, child) => LinearProgressIndicator(
          value: animatedProgress,
          minHeight: height,
          backgroundColor: const Color(0xFF353535),
          color: color,
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon) => Card(
      child: Padding(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: green),
            const SizedBox(height: 15),
            Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.w800, fontSize: 25)),
            const SizedBox(height: 3),
            Text(title,
                style: TextStyle(
                    color: Color.fromARGB(255, 245, 242, 242), fontSize: 12)),
          ])));

  Future<Food?> _addCustomFoodDialog() async {
    final name = TextEditingController();
    final calories = TextEditingController();
    final protein = TextEditingController();
    final carbs = TextEditingController();
    final fat = TextEditingController();
    String? error;
    final food = await showDialog<Food>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('إضافة طعام جديد'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('أدخل القيم الموجودة على الملصق لكل ١٠٠ غرام.'),
              const SizedBox(height: 12),
              TextField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'اسم الطعام')),
              const SizedBox(height: 8),
              TextField(
                  controller: calories,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'السعرات الحرارية', suffixText: 'سعرة')),
              const SizedBox(height: 8),
              TextField(
                  controller: protein,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'البروتين', suffixText: 'غ')),
              const SizedBox(height: 8),
              TextField(
                  controller: carbs,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'الكربوهيدرات', suffixText: 'غ')),
              const SizedBox(height: 8),
              TextField(
                  controller: fat,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'الدهون', suffixText: 'غ')),
              if (error != null) ...[
                const SizedBox(height: 8),
                Align(
                    alignment: Alignment.centerRight,
                    child: Text(error!,
                        style: const TextStyle(color: Colors.red))),
              ],
            ]),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('إلغاء')),
            ElevatedButton(
              onPressed: () {
                final foodName = name.text.trim();
                double? parse(TextEditingController controller) =>
                    double.tryParse(
                        controller.text.trim().replaceAll(',', '.'));
                final kcal = parse(calories);
                final proteinValue = parse(protein);
                final carbsValue = parse(carbs);
                final fatValue = parse(fat);
                final duplicate = Food.catalog.any((item) =>
                        item.name.toLowerCase() == foodName.toLowerCase()) ||
                    _customFoods.any((item) =>
                        item.name.toLowerCase() == foodName.toLowerCase());
                if (foodName.isEmpty || duplicate) {
                  refresh(() => error = duplicate
                      ? 'هذا الطعام مسجل بهذا الاسم بالفعل'
                      : 'اكتب اسم الطعام');
                  return;
                }
                if (kcal == null ||
                    proteinValue == null ||
                    carbsValue == null ||
                    fatValue == null ||
                    kcal < 0 ||
                    proteinValue < 0 ||
                    carbsValue < 0 ||
                    fatValue < 0) {
                  refresh(
                      () => error = 'أدخل أرقامًا صحيحة غير سالبة لكل القيم');
                  return;
                }
                Navigator.pop(dialogContext,
                    Food(foodName, kcal, proteinValue, carbsValue, fatValue));
              },
              child: const Text('حفظ الطعام'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    calories.dispose();
    protein.dispose();
    carbs.dispose();
    fat.dispose();
    if (food == null || !mounted) return null;
    setState(() => _customFoods.add(food));
    await _save();
    return food;
  }

  Future<void> _chooseFood() async {
    final selection = await showModalBottomSheet<FoodPickerResult>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        builder: (context) => FoodPicker(customFoods: _customFoods));
    if (selection == null || !mounted) return;
    Food? selectedFood = selection.food;
    if (selection.addCustom) selectedFood = await _addCustomFoodDialog();
    if (selectedFood == null || !mounted) return;
    final food = selectedFood;
    final quantity = TextEditingController(text: '100');
    final grams = await showDialog<double>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(food.name),
              content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('أدخل الكمية بالجرام'),
                    const SizedBox(height: 12),
                    TextField(
                        controller: quantity,
                        autofocus: true,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        decoration: const InputDecoration(suffixText: 'غرام')),
                    const SizedBox(height: 12),
                    Text(
                        'لكل 100 غ: ${food.calories.round()} سعرة · بروتين ${food.protein}غ · كربوهيدرات ${food.carbs}غ · دهون ${food.fat}غ',
                        style: const TextStyle(fontSize: 12, height: 1.4)),
                    if (food.source != null) ...[
                      const SizedBox(height: 8),
                      Text('المصدر: ${food.source}',
                          style: const TextStyle(
                              fontSize: 11, color: Colors.white70)),
                    ],
                  ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('إلغاء')),
                ElevatedButton(
                    onPressed: () {
                      final value =
                          double.tryParse(quantity.text.replaceAll(',', '.'));
                      if (value != null && value > 0) {
                        Navigator.pop(context, value);
                      }
                    },
                    child: const Text('إضافة'))
              ],
            ));
    if (grams != null && mounted) await _addMeal(food, grams);
  }

  Future<void> _addWorkoutDialog() async {
    const exercises = [
      'ضغط صدر بالبار',
      'ضغط صدر دمبل',
      'سحب علوي',
      'تجديف',
      'سكوات',
      'ضغط كتف',
      'رفعة ميتة',
      'بايسبس',
      'ترايسبس',
      'تمرين مخصص'
    ];
    String selected = exercises.first;
    String? error;
    final custom = TextEditingController();
    final setCount = TextEditingController(text: '3');
    final weights = <TextEditingController>[
      for (var i = 0; i < 3; i++) TextEditingController(text: '20')
    ];
    final reps = <TextEditingController>[
      for (var i = 0; i < 3; i++) TextEditingController(text: '10')
    ];
    final result = await showDialog<List<dynamic>>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
            builder: (context, refresh) => AlertDialog(
                  title: const Text('تسجيل تمرين'),
                  content: SingleChildScrollView(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                    DropdownButtonFormField<String>(
                        value: selected,
                        decoration: const InputDecoration(labelText: 'التمرين'),
                        items: exercises
                            .map((e) =>
                                DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (value) =>
                            refresh(() => selected = value ?? exercises.first)),
                    if (selected == 'تمرين مخصص') ...[
                      const SizedBox(height: 10),
                      TextField(
                          controller: custom,
                          decoration:
                              const InputDecoration(labelText: 'اسم التمرين'))
                    ],
                    const SizedBox(height: 10),
                    TextField(
                      controller: setCount,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: 'عدد الجولات', helperText: 'من 1 إلى 10'),
                      onChanged: (value) {
                        final count = int.tryParse(value);
                        if (count == null || count < 1 || count > 10) return;
                        refresh(() {
                          while (weights.length < count) {
                            weights.add(TextEditingController(text: '20'));
                            reps.add(TextEditingController(text: '10'));
                          }
                          while (weights.length > count) {
                            weights.removeLast().dispose();
                            reps.removeLast().dispose();
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    for (var i = 0; i < weights.length; i++) ...[
                      Align(
                          alignment: Alignment.centerRight,
                          child: Text('الجولة ${i + 1}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700))),
                      const SizedBox(height: 6),
                      Row(children: [
                        Expanded(
                            child: TextField(
                                controller: weights[i],
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                decoration: const InputDecoration(
                                    labelText: 'الوزن (كغ)'))),
                        const SizedBox(width: 8),
                        Expanded(
                            child: TextField(
                                controller: reps[i],
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                    labelText: 'التكرارات'))),
                      ]),
                      const SizedBox(height: 10),
                    ],
                    if (error != null)
                      Align(
                          alignment: Alignment.centerRight,
                          child: Text(error!,
                              style: const TextStyle(color: Colors.red))),
                  ])),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('إلغاء')),
                    ElevatedButton(
                      onPressed: () {
                        final count = int.tryParse(setCount.text);
                        final name = selected == 'تمرين مخصص'
                            ? custom.text.trim()
                            : selected;
                        if (name.isEmpty ||
                            count == null ||
                            count < 1 ||
                            count > 10 ||
                            weights.length != count) {
                          refresh(() => error =
                              'أدخل اسم التمرين وعدد جولات من 1 إلى 10');
                          return;
                        }
                        final details = <WorkoutSetEntry>[];
                        for (var i = 0; i < count; i++) {
                          final weight = double.tryParse(
                              weights[i].text.replaceAll(',', '.'));
                          final repCount = int.tryParse(reps[i].text);
                          if (weight == null ||
                              weight < 0 ||
                              repCount == null ||
                              repCount < 1) {
                            refresh(
                                () => error = 'تحقق من وزن وتكرارات كل جولة');
                            return;
                          }
                          details.add(
                              WorkoutSetEntry(weight: weight, reps: repCount));
                        }
                        Navigator.pop(dialogContext, [name, details]);
                      },
                      child: const Text('حفظ'),
                    ),
                  ],
                )));
    custom.dispose();
    setCount.dispose();
    for (final controller in weights) {
      controller.dispose();
    }
    for (final controller in reps) {
      controller.dispose();
    }
    if (result != null && mounted) {
      await _addWorkout(
          result[0] as String, result[1] as List<WorkoutSetEntry>);
    }
  }

  Future<void> _editGoals() async {
    final weight = TextEditingController(text: _nice(_weightKg));
    final height = TextEditingController(text: _nice(_heightCm));
    final age = TextEditingController(text: '$_age');
    final knownCalories = TextEditingController(
        text: _manualCalories == null ? '' : '$_manualCalories');
    var gender = _gender;
    var activity = _activityLevel;
    var goal = _goalType;
    String? error;

    double estimate(String sex, String level) {
      final w =
          double.tryParse(weight.text.trim().replaceAll(',', '.')) ?? _weightKg;
      final h =
          double.tryParse(height.text.trim().replaceAll(',', '.')) ?? _heightCm;
      final a = int.tryParse(age.text.trim()) ?? _age;
      final bmr = sex == 'male'
          ? 10 * w + 6.25 * h - 5 * a + 5
          : 10 * w + 6.25 * h - 5 * a - 161;
      final multiplier = level == 'sedentary'
          ? 1.2
          : level == 'light'
              ? 1.375
              : level == 'active'
                  ? 1.55
                  : level == 'veryActive'
                      ? 1.725
                      : level == 'athlete'
                          ? 1.9
                          : 1.55;
      return bmr * multiplier;
    }

    final result = await showDialog<List<dynamic>>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, refresh) => AlertDialog(
          title: const Text('بياناتك وأهدافك'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextField(
                  controller: weight,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'الوزن', suffixText: 'كغ'),
                  onChanged: (_) => refresh(() {})),
              const SizedBox(height: 10),
              TextField(
                  controller: height,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                      labelText: 'الطول', suffixText: 'سم'),
                  onChanged: (_) => refresh(() {})),
              const SizedBox(height: 10),
              TextField(
                  controller: age,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: 'العمر', suffixText: 'سنة'),
                  onChanged: (_) => refresh(() {})),
              const SizedBox(height: 10),
              TextField(
                  controller: knownCalories,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: 'سعراتك المعروفة (اختياري)',
                      suffixText: 'سعرة',
                      helperText:
                          'اتركها فارغة ليحسب التطبيق السعرات من بياناتك وخطتك.'),
                  onChanged: (_) => refresh(() {})),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(labelText: 'الجنس'),
                items: const [
                  DropdownMenuItem(value: 'male', child: Text('ذكر')),
                  DropdownMenuItem(value: 'female', child: Text('أنثى')),
                ],
                onChanged: (value) => refresh(() => gender = value ?? 'male'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: activity,
                decoration: const InputDecoration(labelText: 'مستوى النشاط'),
                items: const [
                  DropdownMenuItem(
                      value: 'sedentary',
                      child: Text('قليل جدًا — عمل مكتبي دون تمرين')),
                  DropdownMenuItem(
                      value: 'light',
                      child: Text('خفيف — تمرين 1 إلى 3 أيام أسبوعيًا')),
                  DropdownMenuItem(
                      value: 'moderate',
                      child: Text('متوسط — تمرين 3 إلى 5 أيام أسبوعيًا')),
                  DropdownMenuItem(
                      value: 'active',
                      child: Text('عالٍ — تمرين 6 إلى 7 أيام أسبوعيًا')),
                  DropdownMenuItem(
                      value: 'veryActive',
                      child: Text('عالٍ جدًا — نشاط بدني شاق يوميًا')),
                  DropdownMenuItem(
                      value: 'athlete',
                      child: Text('رياضي — تدريب مكثف مع عمل بدني')),
                ],
                onChanged: (value) =>
                    refresh(() => activity = value ?? 'moderate'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: goal,
                decoration: const InputDecoration(labelText: 'خطة السعرات'),
                items: const [
                  DropdownMenuItem(
                      value: 'maintenance', child: Text('المحافظة')),
                  DropdownMenuItem(
                      value: 'bulk', child: Text('الضخامة (+250 سعرة)')),
                  DropdownMenuItem(
                      value: 'cut', child: Text('التنشيف (−500 سعرة)')),
                ],
                onChanged: (value) =>
                    refresh(() => goal = value ?? 'maintenance'),
              ),
              const SizedBox(height: 12),
              Builder(builder: (_) {
                final maintenance = estimate(gender, activity).round();
                final typedCalories = int.tryParse(knownCalories.text.trim());
                final planCalories = goal == 'bulk'
                    ? maintenance + 250
                    : goal == 'cut'
                        ? (maintenance - 500 < 1000 ? 1000 : maintenance - 500)
                        : maintenance;
                final target = typedCalories ?? planCalories;
                return Text(
                    'المحافظة: $maintenance سعرة\n'
                    'الضخامة: ${maintenance + 250} سعرة\n'
                    'التنشيف: ${maintenance - 500 < 1000 ? 1000 : maintenance - 500} سعرة\n'
                    'الهدف المستخدم للماكروز: $target سعرة',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        height: 1.5, fontWeight: FontWeight.w600));
              }),
              if (error != null) ...[
                const SizedBox(height: 8),
                Text(error!, style: const TextStyle(color: Colors.red)),
              ],
            ]),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('إلغاء')),
            ElevatedButton(
                onPressed: () {
                  final w =
                      double.tryParse(weight.text.trim().replaceAll(',', '.'));
                  final h =
                      double.tryParse(height.text.trim().replaceAll(',', '.'));
                  final a = int.tryParse(age.text.trim());
                  final typedCalories = knownCalories.text.trim().isEmpty
                      ? null
                      : int.tryParse(knownCalories.text.trim());
                  if (w == null ||
                      h == null ||
                      a == null ||
                      w < 20 ||
                      w > 500 ||
                      h < 80 ||
                      h > 250 ||
                      a < 13 ||
                      a > 100) {
                    refresh(() => error =
                        'تحقق من القيم: الوزن 20–500 كغ، والطول 80–250 سم، والعمر 13–100 سنة.');
                    return;
                  }
                  if (knownCalories.text.trim().isNotEmpty &&
                      (typedCalories == null ||
                          typedCalories < 500 ||
                          typedCalories > 10000)) {
                    refresh(() => error =
                        'أدخل سعرات صحيحة بين 500 و10000، أو اترك الخانة فارغة.');
                    return;
                  }
                  Navigator.pop(dialogContext,
                      [w, h, a, gender, activity, goal, typedCalories]);
                },
                child: const Text('حفظ')),
          ],
        ),
      ),
    );
    weight.dispose();
    height.dispose();
    age.dispose();
    knownCalories.dispose();
    if (result != null && mounted) {
      setState(() {
        _weightKg = result[0] as double;
        _heightCm = result[1] as double;
        _age = result[2] as int;
        _gender = result[3] as String;
        _activityLevel = result[4] as String;
        _goalType = result[5] as String;
        _manualCalories = result[6] as int?;
      });
      await _save();
    }
  }
}

class FoodPickerResult {
  const FoodPickerResult.food(this.food) : addCustom = false;
  const FoodPickerResult.addCustom()
      : food = null,
        addCustom = true;

  final Food? food;
  final bool addCustom;
}

class FoodPicker extends StatefulWidget {
  const FoodPicker({super.key, required this.customFoods});
  final List<Food> customFoods;
  @override
  State<FoodPicker> createState() => _FoodPickerState();
}

class _FoodPickerState extends State<FoodPicker> {
  String query = '';
  bool _searching = false;
  String? _searchError;
  List<Food> _onlineFoods = [];
  DateTime? _lastOnlineSearch;

  Future<void> _searchOnlineFoods() async {
    final term = query.trim();
    if (term.length < 2 || _searching) return;
    final now = DateTime.now();
    if (_lastOnlineSearch != null &&
        now.difference(_lastOnlineSearch!) < const Duration(seconds: 6)) {
      setState(() => _searchError = 'انتظر 6 ثوانٍ قبل البحث مرة أخرى.');
      return;
    }
    setState(() {
      _searching = true;
      _searchError = null;
      _onlineFoods = [];
    });
    _lastOnlineSearch = now;
    try {
      final uri = Uri.https('world.openfoodfacts.org', '/cgi/search.pl', {
        'search_terms': term,
        'search_simple': '1',
        'action': 'process',
        'json': '1',
        'page_size': '20',
        'fields':
            'code,product_name,product_name_ar,generic_name,brands,nutriments',
      });
      final response = await http.get(uri, headers: {
        'User-Agent': 'LaLittakhadhalNutritionTracker/1.1 (Flutter app)',
      }).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }
      final decoded = jsonDecode(response.body);
      final products = decoded is Map ? decoded['products'] : null;
      final results = <Food>[];
      if (products is List) {
        for (final product in products) {
          if (product is! Map) continue;
          final food =
              _foodFromOpenFoodFacts(Map<String, dynamic>.from(product));
          if (food != null &&
              !results.any((saved) =>
                  saved.code == food.code || saved.name == food.name)) {
            results.add(food);
          }
        }
      }
      if (mounted) setState(() => _onlineFoods = results);
    } catch (_) {
      if (mounted) {
        setState(() => _searchError =
            'تعذر البحث في قاعدة الأطعمة. تحقق من الاتصال وحاول مجددًا.');
      }
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localFoods = [...Food.catalog, ...widget.customFoods]
        .where((food) =>
            query.trim().isEmpty ||
            food.name.toLowerCase().contains(query.trim().toLowerCase()))
        .toList();
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            18, 16, 18, MediaQuery.of(context).viewInsets.bottom + 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.white54,
                  borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 15),
          const Align(
              alignment: Alignment.centerRight,
              child: Text('اختر الطعام',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19))),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
                child: TextField(
              onChanged: (value) => setState(() {
                query = value;
                _searchError = null;
                _onlineFoods = [];
              }),
              onSubmitted: (_) => _searchOnlineFoods(),
              decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search), hintText: 'ابحث عن طعام'),
            )),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'بحث في قاعدة المنتجات',
              onPressed: _searching ? null : _searchOnlineFoods,
              icon: _searching
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.travel_explore),
            ),
          ]),
          const SizedBox(height: 6),
          const Align(
              alignment: Alignment.centerRight,
              child: Text(
                  'قاعدة محلية للأطعمة الأساسية، وبحث اختياري عن المنتجات المعبأة.',
                  style: TextStyle(fontSize: 11, color: Colors.white70))),
          if (_searchError != null)
            Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(_searchError!,
                    style: const TextStyle(color: Colors.orangeAccent))),
          const SizedBox(height: 8),
          Flexible(
              child: ListView(shrinkWrap: true, children: [
            ListTile(
              leading: const Icon(Icons.add_circle_outline, color: green),
              title: const Text('إضافة طعام غير موجود'),
              subtitle: const Text('أدخل القيم لكل ١٠٠ غرام'),
              onTap: () =>
                  Navigator.pop(context, const FoodPickerResult.addCustom()),
            ),
            if (localFoods.isNotEmpty)
              const Padding(
                  padding: EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: Text('الأطعمة الأساسية',
                      style: TextStyle(fontWeight: FontWeight.w700))),
            ...localFoods.map((food) => ListTile(
                  title: Text(food.name,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(
                      '${food.calories.round()} سعرة لكل 100 غ · بروتين ${food.protein}غ${food.source == null ? '' : ' · ${food.source}'}'),
                  trailing: const Icon(Icons.add_circle_outline, color: green),
                  onTap: () =>
                      Navigator.pop(context, FoodPickerResult.food(food)),
                )),
            if (_onlineFoods.isNotEmpty)
              const Padding(
                  padding: EdgeInsets.fromLTRB(12, 8, 12, 4),
                  child: Text('نتائج Open Food Facts',
                      style: TextStyle(fontWeight: FontWeight.w700))),
            ..._onlineFoods.map((food) => ListTile(
                  title: Text(food.name,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(
                      '${food.calories.round()} سعرة لكل 100 غ · بروتين ${food.protein}غ · Open Food Facts'),
                  trailing: const Icon(Icons.add_circle_outline, color: green),
                  onTap: () =>
                      Navigator.pop(context, FoodPickerResult.food(food)),
                )),
            if (!_searching &&
                query.trim().length >= 2 &&
                localFoods.isEmpty &&
                _onlineFoods.isEmpty &&
                _searchError == null)
              const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                      'ما لقينا نتائج. جرّب البحث بالإنجليزية أو أضف الطعام يدويًا.')),
            const Divider(),
            const Padding(
                padding: EdgeInsets.fromLTRB(12, 6, 12, 8),
                child: Text(
                    'Open Food Facts: قاعدة مفتوحة يضيف بياناتها المستخدمون؛ راجع الملصق الغذائي عند توفره. بيانات المنتجات المضافة محفوظة بترخيص ODbL.\nالأطباق السعودية المحلية: جداول تراكيب الأغذية السعودي، الهيئة العامة للغذاء والدواء. تختلف القيم باختلاف الوصفة والحصة.\nللبحث الموسع من الهيئة: fd.sfda.gov.sa',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 11, height: 1.5, color: Colors.white70))),
          ])),
        ]),
      ),
    );
  }
}

String _dateKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
String _nice(double value) => value == value.roundToDouble()
    ? value.round().toString()
    : value.toStringAsFixed(1);
