import pandas as pd
import numpy as np

def load_data(path='data/nutrition_data.csv'):
    """
    Loads nutrition data.
    """
    try:
        return pd.read_csv(path)
    except:
        return None

def filter_food_by_goals_and_conditions(df, goals, conditions):
    """
    Advanced AI filtering for Kaggle/USDA-style datasets.
    """
    if df is None: return pd.DataFrame()
    
    filtered_df = df.copy()
    
    # Map high-level goals to nutrient densities
    if 'Weight Loss' in goals:
        # High fiber, lower calorie density
        filtered_df = filtered_df[filtered_df['Fiber'] > 2.0]
        filtered_df = filtered_df[filtered_df['Calories'] < 400]
    
    if 'Muscle Gain' in goals:
        # High protein
        filtered_df = filtered_df[filtered_df['Protein'] > 10.0]

    # Medical AI Filters
    if 'Diabetes' in conditions:
        # Low sugar focus
        filtered_df = filtered_df[filtered_df['Sugar'] < 5.0]
    
    if 'Hypertension (BP)' in conditions:
        # Low sodium focus
        filtered_df = filtered_df[filtered_df['Sodium'] < 150.0]
        
    return filtered_df

def recommend_foods_by_category(df, count=3):
    """
    Intelligent sampling from the filtered dataset.
    """
    if df is None or df.empty: return {}
    
    categories = df['Category'].unique()
    recommendations = {}
    
    for category in categories:
        cat_df = df[df['Category'] == category]
        # Sort by 'Health Density' (Protein + Fiber / Calories) for prize-winning logic
        cat_df['Health_Score'] = (cat_df['Protein'] + cat_df['Fiber']) / (cat_df['Calories'] + 1)
        top_items = cat_df.sort_values(by='Health_Score', ascending=False).head(count)
        recommendations[category] = top_items
    
    return recommendations
