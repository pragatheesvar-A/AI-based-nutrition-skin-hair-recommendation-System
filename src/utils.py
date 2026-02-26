
def calculate_bmr(weight, height, age, gender):
    """
    Calculates BMR using the Mifflin-St Jeor Equation.
    """
    if gender.lower() == 'male':
        return (10 * weight) + (6.25 * height) - (5 * age) + 5
    else:
        return (10 * weight) + (6.25 * height) - (5 * age) - 161

def calculate_tdee(bmr, activity_level):
    """
    Calculates TDEE based on activity level.
    """
    multipliers = {
        'Sedentary': 1.2,
        'Lightly active': 1.375,
        'Moderately active': 1.55,
        'Very active': 1.725,
        'Extra active': 1.9
    }
    return bmr * multipliers.get(activity_level, 1.2)

def calculate_bmi(weight, height):
    """
    Calculates BMI (Body Mass Index).
    Height should be in cm.
    """
    height_m = height / 100
    return weight / (height_m ** 2)

def get_bmi_category(bmi):
    if bmi < 18.5:
        return 'Underweight'
    elif 18.5 <= bmi < 25:
        return 'Normal weight'
    elif 25 <= bmi < 30:
        return 'Overweight'
    else:
        return 'Obesity'

def calculate_macronutrients(tdee, goal):
    """
    Calculates macronutrient distribution based on health goal.
    Returns: Calories, Protein (g), Carbs (g), Fats (g)
    """
    # Adjust TDEE based on goal
    if goal == 'Weight Loss':
        target_calories = tdee - 500
        # High protein, moderate fat, low carb
        p_ratio, c_ratio, f_ratio = 0.4, 0.3, 0.3
    elif goal == 'Muscle Gain':
        target_calories = tdee + 400
        # High protein, high carb, moderate fat
        p_ratio, c_ratio, f_ratio = 0.3, 0.45, 0.25
    elif goal == 'Maintenance':
        target_calories = tdee
        # Balanced
        p_ratio, c_ratio, f_ratio = 0.3, 0.4, 0.3
    else: # Default
        target_calories = tdee
        p_ratio, c_ratio, f_ratio = 0.3, 0.4, 0.3
    
    protein = (target_calories * p_ratio) / 4
    carbs = (target_calories * c_ratio) / 4
    fats = (target_calories * f_ratio) / 9
    
    return round(target_calories), round(protein), round(carbs), round(fats)
