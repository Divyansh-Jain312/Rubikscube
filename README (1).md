# 🧩 Rubik's Cube Solver

A full-stack Rubik's Cube solver with both 2D and interactive 3D views. Color your cube, get step-by-step solutions, and watch animated solve sequences!

![Rubik's Cube Solver](https://img.shields.io/badge/Rubik's-Cube%20Solver-blue?style=for-the-badge)
![React](https://img.shields.io/badge/React-18.x-61DAFB?style=flat-square&logo=react)
![Flask](https://img.shields.io/badge/Flask-2.3.x-000000?style=flat-square&logo=flask)
![Three.js](https://img.shields.io/badge/Three.js-3D-black?style=flat-square&logo=three.js)

## ✨ Features

### 🎯 Dual View Modes
- **2D Flat View**: Traditional unfolded cube layout
- **3D Interactive View**: Rotate, zoom, and interact with a realistic 3D cube

### 🎨 Smart Color Input
- Click-to-paint interface for easy cube coloring
- Real-time validation with helpful error messages
- Support for all standard cube colors (white, yellow, red, orange, blue, green)

### 🧠 Advanced Solving
- Uses the **Kociemba algorithm** for optimal solutions
- Step-by-step instructions with move animations
- Visual feedback showing current move on the cube

### 📱 Responsive Design
- Works seamlessly on desktop, tablet, and mobile
- Adaptive UI that scales to any screen size
- Touch-friendly controls for mobile devices

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- Python 3.7+
- pip (Python package manager)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/rubiks-cube-solver.git
   cd rubiks-cube-solver
   ```

2. **Set up the backend**
   ```bash
   # Install Python dependencies
   pip install -r requirements.txt
   
   # Start the Flask server
   python app.py
   ```
   The backend will run on `http://localhost:5000`

3. **Set up the frontend**
   ```bash
   # Install Node.js dependencies
   npm install
   
   # Start the React development server
   npm start
   ```
   The frontend will run on `http://localhost:3000`

## 🎮 How to Use

### 1. Choose Your View
Switch between 2D flat view and interactive 3D view using the toggle buttons.

### 2. Color Your Cube
- Select a color from the palette
- Click on any tile to paint it that color
- In 3D view: drag to rotate, scroll to zoom, right-click to pan

### 3. Get Your Solution
- Click "Solve!" to validate your cube and get step-by-step instructions
- Follow along with the animated moves
- Each step shows exactly what to do

### 4. Useful Tools
- **Scramble**: Generate a random solvable cube configuration
- **Reset**: Return to standard solved cube colors
- **Clear**: Make all tiles white for manual coloring

## 🏗️ Project Structure

```
rubiks-cube-solver/
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Cube2D.jsx          # 2D cube display
│   │   │   ├── Cube3D.jsx          # 3D cube with Three.js
│   │   │   ├── ColorPalette.jsx    # Color selection
│   │   │   ├── ErrorModal.jsx      # Error display
│   │   │   └── SolverSteps.jsx     # Step-by-step guide
│   │   ├── App.jsx                 # Main application
│   │   └── App.css                 # Responsive styles
├── backend/
│   ├── app.py                      # Flask API server
│   ├── cube_solver.py              # Kociemba algorithm integration
│   ├── cube_validator.py           # Cube state validation
│   └── requirements.txt            # Python dependencies
└── README.md
```

## 🔧 Technical Details

### Backend (Flask + Python)
- **Flask**: RESTful API for cube operations
- **Kociemba Algorithm**: Optimal Rubik's cube solving
- **NumPy**: Efficient array operations for cube state management
- **Flask-CORS**: Cross-origin request handling

### Frontend (React + Three.js)
- **React 18**: Modern functional components with hooks
- **Three.js**: 3D rendering and animations
- **@react-three/fiber**: React renderer for Three.js
- **@react-three/drei**: Useful helpers for 3D scenes
- **Responsive CSS**: Mobile-first design with clamp() and CSS Grid

### Key Algorithms
- **Dynamic Color Mapping**: Flexible cube orientation support
- **State Validation**: Ensures solvable cube configurations
- **Move Sequence Generation**: Converts algorithm output to visual steps

## 📱 Browser Support

- ✅ Chrome 90+
- ✅ Firefox 90+
- ✅ Safari 14+
- ✅ Edge 90+
- ⚠️ WebGL required for 3D view

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Kociemba Algorithm** by Herbert Kociemba
- **Three.js** community for 3D rendering tools
- **React Three Fiber** for seamless React-Three.js integration

## 🐛 Known Issues

- 3D view requires WebGL support
- Mobile performance may vary on older devices
- Some color combinations may be difficult to distinguish

## 📞 Support

Having issues? Check out the [Issues](https://github.com/yourusername/rubiks-cube-solver/issues) page or create a new issue with details about your problem.

---

Made with ❤️ and lots of ☕ | [Live Demo](https://your-demo-link.com)