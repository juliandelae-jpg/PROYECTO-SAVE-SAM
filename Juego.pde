// ============================================================================
// UPDATE GAME - Actualiza la lógica del juego (movimiento, colisiones, etc.)
// ============================================================================
void updateGame() {
  player.update();  // Actualizar posición y animación del jugador

  // Verificar si el jugador perdió (vida = 0)
  if (vida <= 0) {
    gameState = GAME_OVER;
  }

  // --- Generar nuevos mensajes ---
  if (millis() - lastMessageTime > messageInterval) {
    spawnMessage();       // Crear nuevo mensaje
    lastMessageTime = millis();  // Resetear temporizador

    // Aumentar dificultad: reducir intervalo (máximo hasta 800ms)
    if (messageInterval > 800) {
      messageInterval -= 50;
    }
  }

  // --- Actualizar cada mensaje en la lista ---
  for (int i = messages.size() - 1; i >= 0; i--) {
    Message msg = messages.get(i);
    msg.update();  // Mover mensaje hacia la derecha

    // --- Colisión con jugador (SAM atrapa el mensaje) ---
    if (player.collidesWith(msg)) {
      if (msg.isGood) {
        // Mensaje bueno atrapado = +1 punto (¡correcto!)
        score += 1;
      } else {
        // Mensaje malo atrapado = penalización según dificultad
        // La dificultad se determina por el intervalo entre mensajes
        if (messageInterval < 1000) {
          // Dificultad ALTA: Game Over instantáneo
          gameState = GAME_OVER;
          if (score > highScore) {
            highScore = score;  // Guardar récord
          }
        } else if (messageInterval < 1500) {
          // Dificultad MEDIA: -5 puntos, -40 de vida
          if(!shieldActive){  // El escudo previene el daño
            score -= 5;
            vida -= 40;
          }
        } else {
          // Dificultad BAJA: -2 puntos, -20 de vida
          if(!shieldActive){
            vida -= 20;
            score -= 2;
          }
        }
      }
      messages.remove(i);  // Eliminar mensaje de la lista
      continue;
    }

    // --- Mensaje llegó al firewall (pasó a través) ---
    if (msg.x > firewallX) {
      if (msg.isGood) {
        // Mensaje bueno pasó sin ser atrapado = -20 de vida (debiste atraparlo)
        vida -= 20;
        if (score > highScore) {
          highScore = score;
        }
      } else {
        // Mensaje malo pasó = +1 punto (¡correcto, los malos deben pasar!)
        score += 1;
      }
      messages.remove(i);  // Eliminar mensaje
    }
  }
}

// ============================================================================
// SHIELD - Dibuja y gestiona el escudo del jugador
// ============================================================================
void shield() {
  textSize(20);
  fill(0);
  text("PRESS Q", 700, 450);  // Indicación de tecla
  image(shieldImage, 650, 520, 100, 100);  // Ícono del escudo
  
  fill(0);
  rect(670, 550, 60, 40);
  // --- Calcular tiempo restante de cooldown ---
  int cooldownTime = 12000;  // 12 segundos de cooldown
  int tiempoRestante = cooldownTime - (millis() - shieldCooldown);

  // --- Mostrar contador si el escudo NO está disponible ---
  if (tiempoRestante > 0 && !shieldActive) {
    
    fill(255, 100, 100);  // Rojo
    textAlign(CENTER, CENTER);
    textSize(16);
    text(tiempoRestante / 1000.0, 700, 570);  // Tiempo en segundos (ej: 11.5)
  } else if (!shieldActive) {
    // Escudo disponible - mostrar "LISTO" en verde
    fill(100, 255, 100);  // Verde
    textAlign(CENTER, CENTER);
    textSize(14);
    text("LISTO", 700, 570);
  }

  // --- Si el escudo está activo ---
  if (shieldActive) {
    // Dibujar bola del escudo alrededor del jugador
    image(shieldBall, player.x, player.y, 100, 100);

    // Desactivar después de 2 segundos
    if (millis()-shieldTime >= 2000) {
      shieldActive = !shieldActive;
    }
  }
}

// ============================================================================
// CLASE PLAYER - Representa al jugador (SAM)
// ============================================================================
class Player {
  float x, y;           // Posición actual del jugador
  float speed = 5;      // Velocidad de movimiento
  int direction = 0;    // Dirección actual: 0=abajo, 1=izquierda, 2=derecha, 3=arriba
  int frame = 0;        // Frame actual de animación (0-3)
  int frameCounter = 0; // Contador para controlar velocidad de animación

  // Constructor: crea el jugador en una posición dada
  Player(float x, float y) {
    this.x = x;
    this.y = y;
  }
  void draw() {
    int spriteIndex = direction * 4 + frame;

    if (spriteIndex < playerSprites.length && playerSprites[spriteIndex] != null) {
      imageMode(CENTER);
      image(playerSprites[spriteIndex], x, y, spriteWidth * 1.5, spriteHeight * 1.5);
    } else {
      // fallback por si falla la imagen
      fill(0, 200, 255);
      ellipse(x, y, 50, 50);
    }
  }

  // Actualiza posición según teclas presionadas y límites de pantalla
  void update() {
    boolean moving = false;

    if (up) {
      y -= speed;
      direction = 3; // arriba
      moving = true;
    }

    if (down) {
      y += speed;
      direction = 0; // abajo
      moving = true;
    }

    if (right) {
      x += speed;
      direction = 2; // derecha (OJO: estaba mal)
      moving = true;
    }

    if (left) {
      x -= speed;
      direction = 1; // izquierda (OJO: estaba mal)
      moving = true;
    }

  // Animación SOLO si se mueve
    if (moving) {
      frameCounter++;
      if (frameCounter > 8) {
        frame = (frame + 1) % 4;
        frameCounter = 0;
      }
    } else {
    // 👉 IMPORTANTE: si no se mueve, quedarse en frame 0 (idle)
      frame = 0;
    }

    x = constrain(x, spriteWidth/2, firewallX - spriteWidth/2);
    y = constrain(y, 90, height - spriteHeight/2);
  }

  // Verifica colisión circular entre jugador y mensaje
  boolean collidesWith(Message msg) {
    // Distancia entre centros < suma de radios
    return dist(x, y, msg.x, msg.y) < (spriteWidth/2 + msg.size/2);
  }
}

// ============================================================================
// START GAME - Inicializa una nueva partida
// ============================================================================
void startGame() {
  gameState = PLAYING;      // Cambiar a estado de juego
  score = 0;                // Resetear puntuación
  vida = 200;               // Resetear vida
  messages.clear();         // Eliminar mensajes existentes
  player.x = width/2;       // Centrar jugador
  player.y = height/2;
  messageInterval = 2000;   // Resetear intervalo (dificultad mínima)
  lastMessageTime = millis();
  instruccionesAbiertas = false;  // Cerrar instrucciones al jugar
}
