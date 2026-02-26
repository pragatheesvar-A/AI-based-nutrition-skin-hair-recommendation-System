
def get_custom_css():
    """
    Returns custom CSS for a premium look.
    """
    return """
    <style>
    /* Main Background & Fonts */
    @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap');

    html, body, [data-testid="stAppViewContainer"] {
        font-family: 'Outfit', sans-serif;
        background: linear-gradient(135deg, #121212 0%, #1e1e1e 100%);
        color: #ffffff;
    }

    /* Sidebar Styling */
    [data-testid="stSidebar"] {
        background: rgba(40, 40, 40, 0.8) !important;
        backdrop-filter: blur(10px);
        border-right: 1px solid rgba(255, 255, 255, 0.1);
    }

    /* Glassmorphic Container */
    .st-emotion-cache-16ids0d, .st-emotion-cache-ke0v6t {
        background: rgba(255, 255, 255, 0.05) !important;
        backdrop-filter: blur(15px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 20px;
        padding: 30px;
        box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
        transition: transform 0.3s ease;
    }

    /* Interactive Buttons */
    .stButton > button {
        background: linear-gradient(90deg, #ff8a00 0%, #da1b60 100%);
        color: white;
        border: none;
        border-radius: 12px;
        padding: 10px 24px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(218, 27, 96, 0.3);
    }

    .stButton > button:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 25px rgba(218, 27, 96, 0.5);
        color: white;
    }

    /* Headlines */
    h1, h2, h3 {
        color: #ffffff;
        font-weight: 700;
        letter-spacing: -0.5px;
    }

    .main-title {
        font-size: 3rem;
        background: linear-gradient(90deg, #00d2ff 0%, #3a7bd5 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        margin-bottom: 30px;
        text-align: center;
    }

    /* Custom Metric Cards */
    .metric-card {
        background: rgba(255, 255, 255, 0.08);
        border-radius: 15px;
        padding: 20px;
        text-align: center;
        border-top: 4px solid #3a7bd5;
        transition: transform 0.2s;
    }
    .metric-card:hover {
        transform: scale(1.02);
    }

    .metric-value {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 5px;
        color: #00d2ff;
    }

    .metric-label {
        font-size: 0.9rem;
        text-transform: uppercase;
        color: #888;
        letter-spacing: 1.5px;
    }

    /* Table Styling */
    .stDataFrame {
        border-radius: 15px;
        overflow: hidden;
    }

    /* Info Boxes */
    .stAlert {
        border-radius: 15px;
        background: rgba(0, 210, 255, 0.1);
        border: 1px solid rgba(0, 210, 255, 0.2);
    }

    /* Input Field Styling */
    .stNumberInput, .stSelectbox, .stTextInput, .stMultiSelect {
        background-color: transparent !important;
    }
    
    div[data-baseweb="select"] {
        background-color: rgba(255, 255, 255, 0.05) !important;
        border-radius: 10px !important;
    }
    
    input {
        color: white !important;
    }
    
    /* Hide Streamlit components for a cleaner look */
    #MainMenu {visibility: hidden;}
    footer {visibility: hidden;}
    header {visibility: hidden;}

    </style>
    """
