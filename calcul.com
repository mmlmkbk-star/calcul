 <!DOCTYPE html><html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Fancy Calculator</title>
  <style>
    /* خلفية متحركة ديناميكية */
    body {
      margin: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(-45deg, #ff7eb3, #ff758c, #42a5f5, #7c4dff);
      background-size: 400% 400%;
      animation: gradient 15s ease infinite;
      font-family: "Poppins", sans-serif;
    }@keyframes gradient {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

.calculator {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(20px);
  border-radius: 20px;
  padding: 20px;
  box-shadow: 0 8px 32px rgba(0,0,0,0.2);
  width: 320px;
  text-align: center;
  z-index: 2;
}

/* اللوغو */
.logo {
  font-size: 2rem;
  font-weight: bold;
  color: #fff;
  text-shadow: 0 0 10px #fff, 0 0 20px #ff7eb3, 0 0 30px #42a5f5;
  margin-bottom: 20px;
}

.display {
  background: rgba(255,255,255,0.2);
  border-radius: 12px;
  padding: 15px;
  margin-bottom: 20px;
  font-size: 1.5rem;
  color: #fff;
  text-align: right;
  overflow-x: auto;
}

.buttons {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 15px;
}

button {
  position: relative;
  background: linear-gradient(145deg, #ffffff30, #00000020);
  border: none;
  border-radius: 15px;
  color: #fff;
  font-size: 1.2rem;
  padding: 20px;
  cursor: pointer;
  transition: transform 0.1s ease, box-shadow 0.2s ease;
  overflow: hidden;
}

button::before {
  content: attr(data-symbol);
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  font-size: 3rem;
  opacity: 0.1;
  pointer-events: none;
}

button:active {
  transform: translateY(3px);
  box-shadow: inset 0 4px 10px rgba(0,0,0,0.4);
}

button:hover {
  box-shadow: 0 0 10px rgba(255,255,255,0.5);
}

  </style>
</head>
<body>
  <div class="calculator">
    <div class="logo">⚡ CalcX</div>
    <div class="display" id="display">0</div>
    <div class="buttons">
      <button onclick="clearDisplay()" data-symbol="C">C</button>
      <button onclick="append('/')" data-symbol="÷">÷</button>
      <button onclick="append('*')" data-symbol="×">×</button>
      <button onclick="backspace()" data-symbol="⌫">⌫</button><button onclick="append('7')" data-symbol="7">7</button>
  <button onclick="append('8')" data-symbol="8">8</button>
  <button onclick="append('9')" data-symbol="9">9</button>
  <button onclick="append('-')" data-symbol="−">−</button>

  <button onclick="append('4')" data-symbol="4">4</button>
  <button onclick="append('5')" data-symbol="5">5</button>
  <button onclick="append('6')" data-symbol="6">6</button>
  <button onclick="append('+')" data-symbol="+">+</button>

  <button onclick="append('1')" data-symbol="1">1</button>
  <button onclick="append('2')" data-symbol="2">2</button>
  <button onclick="append('3')" data-symbol="3">3</button>
  <button onclick="calculate()" data-symbol="=">=</button>

  <button onclick="append('0')" data-symbol="0" style="grid-column: span 2">0</button>
  <button onclick="append('.')" data-symbol=".">.</button>
</div>

  </div>  <script>
    const display = document.getElementById("display");

    function append(value) {
      if (display.innerText === "0") {
        display.innerText = value;
      } else {
        display.innerText += value;
      }
      playSound();
    }

    function clearDisplay() {
      display.innerText = "0";
      playSound();
    }

    function backspace() {
      display.innerText = display.innerText.slice(0, -1) || "0";
      playSound();
    }

    function calculate() {
      try {
        display.innerText = eval(display.innerText);
      } catch {
        display.innerText = "Error";
      }
      playSound();
    }

    // إضافة صوت بسيط عند الضغط على الأزرار
    function playSound() {
      const audio = new Audio("https://actions.google.com/sounds/v1/cartoon/wood_plank_flicks.ogg");
      audio.volume = 0.2;
      audio.play();
    }
  </script></body>
</html>
