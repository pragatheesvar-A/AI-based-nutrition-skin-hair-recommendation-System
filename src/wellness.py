import pandas as pd
import numpy as np

def load_wellness_data(path='data/skin_hair_routines.csv'):
    """
    Loads skincare and haircare data.
    """
    try:
        return pd.read_csv(path)
    except:
        return None

def recommend_skin_hair_routines(df, skin_type, hair_type, goals):
    """
    Filtering-based AI logic for wellness routines.
    """
    if df is None:
        return {}
    
    # Filter by user types
    skin_df = df[df['Category'] == 'Skincare']
    # Match oily/dry/normal etc. roughly
    skin_df = skin_df[skin_df['Type'].str.contains(skin_type, case=False, na=False) | (skin_df['Type'] == 'All Types')]
    
    hair_df = df[df['Category'] == 'Haircare']
    hair_df = hair_df[hair_df['Type'].str.contains(hair_type, case=False, na=False) | (hair_df['Type'] == 'All Hair Types')]
    
    # Filter by goals
    if "Acne Clear" in goals:
        skin_df = skin_df[skin_df['Goal'].str.contains('Acne|Clear', case=False, na=False)]
    if "Anti-Aging" in goals:
        skin_df = skin_df[skin_df['Goal'].str.contains('Aging|Glow', case=False, na=False)]
    if "Hair Growth" in goals:
        hair_df = hair_df[hair_df['Goal'].str.contains('Growth|Density', case=False, na=False)]
    
    # Sample top recommendations
    return {
        'Morning Skincare': skin_df[skin_df['Timing'] == 'Morning'].head(3),
        'Evening Skincare': skin_df[skin_df['Timing'] == 'Evening'].head(3),
        'Morning Haircare': hair_df[hair_df['Timing'] == 'Morning'].head(2),
        'Evening Haircare': hair_df[hair_df['Timing'] == 'Evening'].head(2),
    }

def get_ingredient_expert_tip(skin_type, hair_type):
    tips = {
        'Oily': "Use Niacinamide to regulate oil and double-cleanse at night.",
        'Dry': "Look for Ceramides and Squalane to lock in moisture. Avoid hot water.",
        'Sensitive': "Stick to fragrance-free products and Centella Asiatica extracts.",
        'Curly': "Use SLES-free shampoos and deep-condition every week.",
        'Thinning': "Massage Scalp with Caffeine or Rosemary oil to boost blood flow."
    }
    return tips.get(skin_type, "Maintain a consistent 3-step routine: Cleanse, Moisturize, SPF.") + " " + tips.get(hair_type, "")
