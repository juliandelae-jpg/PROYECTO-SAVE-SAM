// ============================================================================
// SPAWN MESSAGE - Crea un nuevo mensaje en una posición aleatoria
// ============================================================================
void spawnMessage() {
  float y = random(90, height - 50);  // Posición Y aleatoria (evita bordes)
  boolean isGood = random(1) < 0.5;   // 50% probabilidad de ser bueno o malo
  // Velocidad base (2-4) + bonus por dificultad (más rápido = menos intervalo)
  float speed = random(2, 4) + (2000 - messageInterval) / 500.0;

  messages.add(new Message(-50, y, isGood, speed));  // Empieza fuera de pantalla a la izquierda
}

// ============================================================================
// CLASE MESSAGE - Representa un mensaje (bala) que vuela de izquierda a derecha
// ============================================================================
class Message {
  float x, y;           // Posición actual
  float speed;          // Velocidad de movimiento
  float size = 50;      // Tamaño del mensaje
  boolean isGood;       // true = mensaje bueno (verde), false = malo (rojo)
  String text;          // Texto del mensaje (se elige al azar del vector correspondiente)

  // Constructor: crea un mensaje en posición dada con tipo y velocidad
  Message(float x, float y, boolean isGood, float speed) {
    this.x = x;
    this.y = y;
    this.isGood = isGood;
    this.speed = speed;

    // Escoger texto aleatorio según si es bueno o malo
    if (isGood) {
      this.text = positivos[int(random(positivos.length))];
    } else {
      this.text = negativos[int(random(negativos.length))];
    }
  }

  // Mueve el mensaje hacia la derecha
  void update() {
    x += speed;
  }

  // Dibuja el mensaje (imagen + texto + estela)
  void draw() {
    // --- DIBUJAR IMAGEN DE BALA ---
    imageMode(CENTER);

    if (isGood) {
      // Mensaje bueno: imagen verde
      if (balaBuena != null) {
        image(balaBuena, x, y, size * 1.8, size);
      } else {
        // Fallback: círculo verde con check
        fill(50, 200, 50);
        stroke(100, 255, 100);
        strokeWeight(2);
        ellipse(x, y, size, size);
        noStroke();
        fill(255);
        textAlign(CENTER, CENTER);
        textSize(24);
        text("✓", x, y);
      }
    } else {
      // Mensaje malo: imagen roja
      if (balaMala != null) {
        image(balaMala, x, y, size * 1.8, size);
      } else {
        // Fallback: círculo rojo con X
        fill(200, 50, 50);
        stroke(255, 100, 100);
        strokeWeight(2);
        ellipse(x, y, size, size);
        noStroke();
        fill(255);
        textAlign(CENTER, CENTER);
        textSize(24);
        text("✗", x, y);
      }
    }

    // --- TEXTO DEL MENSAJE ---
    // Dibuja el texto aleatorio dentro de la bala
    fill(255);  // Blanco
    textAlign(CENTER, CENTER);
    textSize(15);
    fill(0);
    text(text, x, y-30);

    // --- ESTELA (efecto de movimiento) ---
    noStroke();
    for (int i = 1; i <= 3; i++) {
      if (isGood) {
        fill(100, 255, 100, 60 - i * 15);  // Verde translúcido
      } else {
        fill(255, 100, 100, 60 - i * 15);  // Rojo translúcido
      }
      ellipse(x - i * speed * 2, y, size - i * 10, size - i * 10);
    }
  }
}
