
def get_chatbot_response(user_query, user_profile=None):
    """
    A specialized Wellness AI Chatbot. 
    Can be expanded with Gemini API.
    """
    query = user_query.lower()
    
    # Context-aware knowledge base
    responses = {
        "hello": "Hello! I am your AI Wellness Assistant. How can I help you with your nutrition or skincare today?",
        "hi": "Hello! I am your AI Wellness Assistant. How can I help you with your nutrition or skincare today?",
        "weight loss": "For weight loss, I recommend focusing on a 500-calorie deficit with high fiber foods like Oats and Spinach. Would you like a meal plan?",
        "protein": "High protein sources include Grilled Chicken, Greek Yogurt, and Chickpeas. Aim for 1.6g per kg of body weight for muscle growth.",
        "acne": "For acne, avoid high-glycemic foods and dairy. Use Salicylic Acid cleansers and increase your Zinc intake (found in Seeds and Nuts).",
        "dry skin": "Hydration is key! Eat more Avocados and Walnuts. Use Hyaluronic Acid serums in your AM routine.",
        "hair loss": "Hair health requires Biotin, Zinc, and Omega-3. I recommend Salmon, Eggs, and Flaxseeds.",
        "trusted": "All our recommendations are based on USDA and official nutritional guidelines, cross-referenced with dermatological best practices.",
        "ingredients": "Our system prioritizes ingredients like Niacinamide, Retinol, and Vitamin C for skin; and Biotin/Caffeine for hair."
    }
    
    # Smart matching
    for key in responses:
        if key in query:
            return responses[key]
            
    return "That's an interesting question! I recommend checking your customized 'Nutrition' or 'Wellness' tabs for specific data-driven advice on that."

def get_chat_css():
    return """
    <style>
    .chat-bubble {
        padding: 15px;
        border-radius: 15px;
        margin-bottom: 10px;
        max-width: 80%;
    }
    .user-bubble {
        background: rgba(0, 210, 255, 0.1);
        align-self: flex-end;
        margin-left: auto;
        border: 1px solid rgba(0, 210, 255, 0.3);
    }
    .ai-bubble {
        background: rgba(218, 27, 96, 0.1);
        align-self: flex-start;
        border: 1px solid rgba(218, 27, 96, 0.3);
    }
    </style>
    """
