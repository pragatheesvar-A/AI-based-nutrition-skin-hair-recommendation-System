
double calculateBMR(double weight, double height, int age, String gender) {
  if (gender.toLowerCase() == 'male') {
    return (10 * weight) + (6.25 * height) - (5 * age) + 5;
  } else {
    return (10 * weight) + (6.25 * height) - (5 * age) - 161;
  }
}

double calculateTDEE(double bmr, String activityLevel) {
  Map<String, double> multipliers = {
    'Sedentary': 1.2,
    'Lightly active': 1.375,
    'Moderately active': 1.55,
    'Very active': 1.725,
    'Extra active': 1.9
  };
  return bmr * (multipliers[activityLevel] ?? 1.2);
}

double calculateBMI(double weight, double height) {
  double heightM = height / 100;
  return weight / (heightM * heightM);
}

String getBMICategory(double bmi) {
  if (bmi < 18.5) return 'Underweight';
  if (bmi < 25) return 'Normal weight';
  if (bmi < 30) return 'Overweight';
  return 'Obesity';
}

class Macros {
  final int calories;
  final int protein;
  final int carbs;
  final int fats;

  Macros({required this.calories, required this.protein, required this.carbs, required this.fats});
}

Macros calculateMacronutrients(double tdee, String goal) {
  double targetCalories;
  double pRatio, cRatio, fRatio;

  if (goal == 'Weight Loss') {
    targetCalories = tdee - 500;
    pRatio = 0.4; cRatio = 0.3; fRatio = 0.3;
  } else if (goal == 'Muscle Gain') {
    targetCalories = tdee + 400;
    pRatio = 0.3; cRatio = 0.45; fRatio = 0.25;
  } else {
    targetCalories = tdee;
    pRatio = 0.3; cRatio = 0.4; fRatio = 0.3;
  }

  return Macros(
    calories: targetCalories.round(),
    protein: ((targetCalories * pRatio) / 4).round(),
    carbs: ((targetCalories * cRatio) / 4).round(),
    fats: ((targetCalories * fRatio) / 9).round(),
  );
}
