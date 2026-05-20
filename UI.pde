// ============================================================================
// DRAW MENU - Dibuja la pantalla del menú principal
// ============================================================================
void drawMenu() {
  // Dibujar botón de configuración (esquina superior izquierda)
  image(configuracion, 5, 5, 50, 50);

  rectMode(CENTER);  // Cambiar a modo centrado para facilitar el centrado de elementos

  // --- Panel semi-transparente del menú ---
  // fill(R, G, B, Alpha) donde Alpha=150 lo hace translúcido
  fill(0, 0, 0, 150);
  rect(width/2, height/2, 500, 400, 20);  // Rectángulo redondeado centrado

  // --- IMAGEN DEL TÍTULO ---
  if (tituloImagen != null) {
    imageMode(CENTER);
    image(tituloImagen, width/2, height/3 - 30, 400, 80);  // Imagen centrada
  } else {
    // Fallback: texto si no hay imagen
    textAlign(CENTER, CENTER);
    textSize(52);
    fill(0, 0, 0, 180);
    text("SAFE WALL", width/2 + 3, height/3 - 27);  // Sombra
    fill(0, 255, 150);
    text("SAFE WALL", width/2, height/3 - 30);  // Texto verde
  }

  // --- BOTÓN DESPLEGABLE DE INSTRUCCIONES ---
  float panelAltura = instruccionesAbiertas ? 180 : 50;  // Altura variable

  // Fondo del panel
  fill(40, 40, 60, 220);  // Azul oscuro casi opaco
  rect(width/2, height/2, 420, panelAltura, 15);  // Panel redondeado

  // Botón desplegable (siempre visible)
  fill(60, 60, 80);  // Gris azulado
  rect(width/2, height/2 - panelAltura/2 + 25, 420, 50, 10);

  // Texto del botón (cambia según estado)
  textAlign(CENTER, CENTER);
  textSize(18);
  fill(255);  // Blanco
  if (instruccionesAbiertas) {
    text("INSTRUCCIONES  ▲", width/2, height/2 - panelAltura/2 + 25);
  } else {
    text("INSTRUCCIONES  ▼", width/2, height/2 - panelAltura/2 + 25);
  }

  // --- Contenido de instrucciones (si está abierto) ---
  if (instruccionesAbiertas) {
    float yInicio = height/2 - 40;
    textSize(16);
    fill(255);  // Blanco
    text("Usa WASD o flechas para mover a SAM", width/2, yInicio);

    fill(255, 100, 100);  // Rojo claro
    text("Deja PASAR mensajes ROJOS (X)", width/2, yInicio + 30);

    fill(100, 255, 100);  // Verde claro
    text("ATRAPA mensajes VERDES (check)", width/2, yInicio + 60);

    fill(255, 200, 100);  // Naranja
    textSize(14);
    text("(Click aquí para cerrar)", width/2, yInicio + 95);
  }

  // --- HIGH SCORE (mejor puntuación) ---
  fill(255, 200, 0);  // Dorado
  textSize(18);
  text("Record: " + highScore, width/2, height/2 + 100);

  // --- BOTÓN JUGAR ---
  // Borde brillante
  fill(0, 255, 120);  // Verde brillante
  rect(width/2, height/2 + 150, 210, 55, 12);  // Borde más grande
  fill(0, 200, 100);  // Verde más oscuro
  rect(width/2, height/2 + 150, 200, 50, 10);  // Interior
  fill(255);  // Blanco
  textSize(26);
  text("JUGAR", width/2, height/2 + 150);
}

// ============================================================================
// DRAW PLAYER ELECTION - Pantalla de selección de personaje
// ============================================================================
void drawPlayerElection() {
  PImage player1 = loadImage("Down_Frame1.png");   // Personaje 1
  PImage player2 = loadImage("Down_Frame1_2.png"); // Personaje 2

  text("Presiona 1 o 2 para seleccionar tu personaje", 0, 100, width, 50);
  imageMode(CENTER);
  image(player1, width/2-width/6, height/2, 256, 256);  // Izquierda
  image(player2, width/2+width/6, height/2, 256, 256);  // Derecha
  text("1", width/2-width/6, height/2+140);
  text("2", width/2+width/6, height/2+140);
}

// ============================================================================
// DRAW BACKGROUND ELECTION - Pantalla de selección de fondo
// ============================================================================
void draw_background_election() {
  PImage bg1 = loadImage("FONDOJUEGO.png");   // Fondo 1
  PImage bg2 = loadImage("FONDOJUEGO1.png");  // Fondo 2

  text("Presiona 3 o 4 para seleccionar el mapa", 0, 100, width, 50);
  imageMode(CENTER);
  image(bg1, width/2-width/6, height/2, 256, 256);
  image(bg2, width/2+width/6, height/2, 256, 256);
  text("3", width/2-width/6, height/2+140);
  text("4", width/2+width/6, height/2+140);
}

// ============================================================================
// DRAW GAME - Dibuja todos los elementos del juego
// ============================================================================
void drawGame() {
  drawFirewall();  // Dibujar la línea del firewall

  // --- Barra de vida ---
  fill(#7CF03A);  // Verde brillante
  rect(10, 50, vida, 30);  // Barra proporcional a la vida actual

  noFill();              // Sin relleno para el borde
  stroke(0);             // Borde negro
  strokeWeight(8);
  rect(10, 50, 200, 30);  // Borde de la barra (200 = vida máxima)

  // --- Dibujar mensajes ---
  for (Message msg : messages) {
    msg.draw();  // Cada mensaje se dibuja a sí mismo
  }

  // --- Dibujar jugador ---
  player.draw();

  // --- Dibujar UI (puntuación, dificultad) ---
  drawUI();

  // --- Dibujar escudo ---
  shield();
}

// ============================================================================
// DRAW FIREWALL - Dibuja la línea del firewall a la derecha
// ============================================================================
void drawFirewall() {
  rectMode(CORNER);

  // Fondo del firewall (rectángulo gris azulado)
  fill(30, 30, 50);
  rect(width - 50, 0, 50, height);  // 50px de ancho, todo el alto

  // Línea brillante del firewall (color pulsante)
  stroke(0, 255, 150, 150 + sin(frameCount * 0.1) * 50);  // Efecto de pulso
  strokeWeight(4);
  line(firewallX, 0, firewallX, height);

  // Efecto de brillo (5 líneas desvanecidas hacia la izquierda)
  for (int i = 0; i < 5; i++) {
    stroke(0, 255, 150, 30 - i * 5);  // Más transparente cada vez
    strokeWeight(10 - i);  // Más delgada cada vez
    line(firewallX - i * 2, 0, firewallX - i * 2, height);
  }
  noStroke();  // Resetear stroke
}

// ============================================================================
// DRAW UI - Dibuja la interfaz de usuario (puntos, dificultad)
// ============================================================================
void drawUI() {
  // Puntuación actual
  fill(255);  // Blanco
  textAlign(LEFT, TOP);
  textSize(24);
  text("Puntos: " + score, 20, 20);

  // Dificultad actual (se calcula según el intervalo)
  fill(255, 200, 0);  // Amarillo
  textAlign(RIGHT, TOP);
  text("Dificultad: " + (messageInterval < 1000 ? "ALTA" : messageInterval < 1500 ? "MEDIA" : "BAJA"), width - 60, 20);
}

// ============================================================================
// DRAW GAME OVER - Dibuja la pantalla de fin del juego
// ============================================================================
void drawGameOver() {
  rectMode(CORNER);

  // --- Capa oscura semi-transparente ---
  fill(0, 0, 0, 150);
  rect(0, 0, width, height);  // Cubre toda la pantalla

  // --- Mensaje GAME OVER ---
  fill(255, 50, 50);  // Rojo
  textAlign(CENTER, CENTER);
  textSize(48);
  text("GAME OVER", width/2, height/3);

  // --- Puntuación final ---
  fill(255);  // Blanco
  textSize(32);
  text("Puntuación: " + score, width/2, height/2);

  // --- Nuevo récord ---
  if (score >= highScore) {
    fill(255, 200, 0);  // Dorado
    textSize(24);
    text("¡NUEVO RÉCORD!", width/2, height/2 + 50);
  }

  // --- Botón REINICIAR ---
  fill(0, 200, 100);  // Verde
  rectMode(CENTER);
  rect(width/2, height/2 + 120, 200, 50, 10);
  fill(0);  // Negro
  textSize(24);
  text("REINICIAR", width/2, height/2 + 120);

  // --- Botón MENÚ ---
  fill(100, 100, 100);  // Gris
  rect(width/2, height/2 + 190, 200, 50, 10);
  fill(255);  // Blanco
  text("MENÚ", width/2, height/2 + 190);
}
