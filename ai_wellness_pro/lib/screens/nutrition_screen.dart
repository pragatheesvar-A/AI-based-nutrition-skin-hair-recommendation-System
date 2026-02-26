import 'package:flutter/material.dart';
import '../utils.dart';

class NutritionEngineScreen extends StatefulWidget {
  const NutritionEngineScreen({super.key});

  @override
  State<NutritionEngineScreen> createState() => _NutritionEngineScreenState();
}

class _NutritionEngineScreenState extends State<NutritionEngineScreen> {
  double weight = 70;
  double height = 175;
  int age = 25;
  String gender = 'Male';
  String goal = 'Maintenance';
  String activity = 'Moderately active';

  @override
  Widget build(BuildContext context) {
    double bmr = calculateBMR(weight, height, age, gender);
    double tdee = calculateTDEE(bmr, activity);
    double bmi = calculateBMI(weight, height);
    Macros macros = calculateMacronutrients(tdee, goal);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.restaurant,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Text(
                'Precision Nutrition Engine',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Panel: Inputs
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    children: [
                      _buildInput(
                        'Weight (kg)',
                        weight,
                        (val) => setState(() => weight = val),
                      ),
                      _buildInput(
                        'Height (cm)',
                        height,
                        (val) => setState(() => height = val),
                      ),
                      _buildInput(
                        'Age',
                        age.toDouble(),
                        (val) => setState(() => age = val.toInt()),
                      ),
                      _buildDropdown('Gender', gender, [
                        'Male',
                        'Female',
                      ], (val) => setState(() => gender = val!)),
                      _buildDropdown('Goal', goal, [
                        'Weight Loss',
                        'Muscle Gain',
                        'Maintenance',
                      ], (val) => setState(() => goal = val!)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 30),
              // Right Panel: Metrics
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildMetricCard(
                          'BMI',
                          bmi.toStringAsFixed(1),
                          getBMICategory(bmi),
                          const Color(0xFF3a7bd5),
                        ),
                        _buildMetricCard(
                          'Daily Target',
                          macros.calories.toString(),
                          'Kcal / Day',
                          const Color(0xFFda1b60),
                        ),
                        _buildMetricCard(
                          'BMR',
                          bmr.toInt().toString(),
                          'Basal Rate',
                          const Color(0xFF00d2ff),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Macronutrient Breakdown',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _buildMacroBar(
                            'Protein',
                            macros.protein,
                            'g',
                            Colors.orange,
                          ),
                          _buildMacroBar(
                            'Carbs',
                            macros.carbs,
                            'g',
                            Colors.green,
                          ),
                          _buildMacroBar('Fats', macros.fats, 'g', Colors.red),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput(String label, double value, Function(double) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          Slider(
            value: value,
            min: label.contains('Age') ? 1 : 10,
            max: label.contains('Height') ? 250 : 200,
            activeColor: Theme.of(context).colorScheme.primary,
            onChanged: onChanged,
          ),
          Center(
            child: Text(
              value.toInt().toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color(0xFF1e1e1e),
            items: items
                .map((i) => DropdownMenuItem(value: i, child: Text(i)))
                .toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, String sub, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border(top: BorderSide(color: color, width: 4)),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white54,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              sub,
              style: const TextStyle(fontSize: 10, color: Colors.white38),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroBar(String label, int value, String unit, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Text(
                '$value$unit',
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: value / 300,
            backgroundColor: Colors.white10,
            color: color,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}
