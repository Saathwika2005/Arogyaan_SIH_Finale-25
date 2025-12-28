# Arogyaan - AI-Powered Smart Yoga Companion

A comprehensive web application for smart yoga training with real-time pose correction feedback. Features an AI-powered yoga instructor with real-time stick figure visualization, helping users perfect their yoga poses through instant corrections and guided practice.

## ✨ Features

- **AI-Powered Yoga Instructor**: Step-by-step guidance with pose instructions and benefits
- **Real-Time Pose Detection**: MediaPipe-based pose analysis with visual feedback
- **Smart Device Integration**: Connect to smart yoga outfit hardware for sensor-based feedback
- **Practice Tracking**: Session history, streaks, and progress analytics
- **Health Assessment**: Personalized health questionnaire and fitness level assessment
- **Breathing & Meditation**: Guided breathing techniques and meditation sessions
- **User Authentication**: Secure login/registration with Supabase
- **Responsive Design**: Modern UI that works on all devices

## 🛠️ Tech Stack

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **State Management**: Zustand
- **3D Graphics**: Three.js, React Three Fiber
- **Pose Detection**: MediaPipe, TensorFlow.js
- **Database**: Supabase (PostgreSQL)

### Backend
- **Framework**: Flask
- **Language**: Python 3.11
- **Pose Processing**: MediaPipe, OpenCV
- **Real-time**: WebSockets

## 📋 Prerequisites

- **Node.js** 18+ and npm
- **Python** 3.11
- **Supabase** account (for database and authentication)
- **Groq API** key (for AI features)

## 🚀 Getting Started

### Frontend Setup

1. **Install dependencies**:
   ```bash
   npm install
   ```

2. **Configure environment variables**:
   ```bash
   cp .env.example .env.local
   ```
   
   Edit `.env.local` and add your credentials:
   ```env
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_url_here
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
   SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here
   GROQ_API_KEY=your-groq-api-key
   ```

3. **Run the development server**:
   ```bash
   npm run dev
   ```

4. **Open your browser**:
   Navigate to [http://localhost:3000](http://localhost:3000)

### Backend Setup

1. **Navigate to the pose-api directory**:
   ```bash
   cd pose-api
   ```

2. **Create a virtual environment** (Python 3.11):
   ```bash
   python3.11 -m venv venv
   ```

3. **Activate the virtual environment**:
   ```bash
   # On macOS/Linux:
   source venv/bin/activate
   
   # On Windows:
   venv\Scripts\activate
   ```

4. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

5. **Run the Flask server**:
   ```bash
   python flask_app.py
   ```

   The backend server will start on `http://localhost:5000` (or the port specified in the file).

## 🏗️ Project Structure

```
Arogya/
├── app/                      # Next.js app directory
│   ├── api/                  # API routes
│   ├── dashboard/            # Dashboard pages
│   ├── practice/             # Practice session pages
│   └── ...
├── components/               # React components
│   ├── features/             # Core features (AI Instructor, Video Player)
│   ├── layout/               # Layout components
│   └── ui/                   # UI components
├── lib/                      # Utilities and services
│   ├── supabase/            # Supabase client setup
│   └── services/            # Business logic services
├── store/                    # Zustand state management
├── data/                     # Static data (asanas, techniques)
├── pose-api/                 # Flask backend
│   ├── flask_app.py         # Main Flask application
│   ├── app.py               # FastAPI alternative
│   └── requirements.txt     # Python dependencies
└── public/                   # Static assets
```

## 📝 Available Scripts

### Frontend
- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm start` - Start production server
- `npm run lint` - Run ESLint

## 🔧 Configuration

### Supabase Setup
1. Create a new project at [supabase.com](https://supabase.com)
2. Get your project URL and API keys from Settings → API
3. Run the SQL migrations in the root directory:
   - `supabase-schema.sql`
   - `supabase-storage-policies.sql`
   - `supabase-health-migration.sql`
   - `supabase-asana-completions.sql`

### Groq API Setup
1. Sign up at [groq.com](https://groq.com)
2. Get your API key from the dashboard
3. Add it to `.env.local`

## 🎯 Usage

1. **Register/Login**: Create an account or sign in
2. **Complete Onboarding**: Fill out health questionnaire and fitness assessment
3. **Connect Device**: Connect your smart yoga outfit (or use test mode)
4. **Select Asana**: Choose a yoga pose from the library
5. **Start Practice**: Begin your session with real-time feedback
6. **Track Progress**: View your practice history and streaks

## 🧪 Development

### Running Both Servers

**Terminal 1** (Frontend):
```bash
npm run dev
```

**Terminal 2** (Backend):
```bash
cd pose-api
source venv/bin/activate  # or venv\Scripts\activate on Windows
python flask_app.py
```

## 📦 Building for Production

### Frontend
```bash
npm run build
npm start
```

### Backend
The Flask server can be run with a production WSGI server like Gunicorn:
```bash
pip install gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 flask_app:app
```


**Built with ❤️ for Smart India Hackathon
