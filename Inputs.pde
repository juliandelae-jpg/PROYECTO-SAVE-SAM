// ============================================================================
// KEY PRESSED - Maneja las teclas presionadas
// ============================================================================
void keyPressed() {
  // --- Activar escudo (tecla Q) ---
  if (millis() - shieldCooldown >= 12000) {  // Verificar cooldown
    if (gameState == PLAYING && (key == 'q' || key == 'Q')) {
      shieldTime = millis();      // Guardar momento de activación
      shieldActive = true;        // Activar escudo
      shieldCooldown = millis();  // Iniciar cooldown
      
    }
  }

  // --- Selección de personaje (teclas 1 y 2) ---
  if (gameState == playerElection && key == '1') {
    // Cargar sprites del personaje 1 (archivos normales)
    for (int dir = 0; dir < 4; dir++) {
      for (int frame = 0; frame < 4; frame++) {
        String filename = directions[dir] + "_Frame" + (frame + 1) + ".png";
        int index = dir * 4 + frame;
        playerSprites[index] = loadImage(filename);
      }
    }
    gameState = backgroundElection;  // Pasar a selección de fondo
  } else {
    if (gameState == playerElection && key == '2') {
      // Cargar sprites del personaje 2 (archivos con _2)
      for (int dir = 0; dir < 4; dir++) {
        for (int frame = 0; frame < 4; frame++) {
          String filename = directions[dir] + "_Frame" + (frame + 1) + "_2.png";
          int index = dir * 4 + frame;
          playerSprites[index] = loadImage(filename);
        }
      }
      gameState = backgroundElection;
    }
  }

  // --- Selección de fondo (teclas 3 y 4) ---
  if (gameState == backgroundElection && key == '3') {
    fondoJuego = loadImage("FONDOJUEGO.png");
    gameState = MENU;
  } else {
    if (gameState == backgroundElection && key == '4') {
      fondoJuego = loadImage("FONDOJUEGO1.png");
      gameState = MENU;
    }
  }
  if (key == 'w' || key == 'W' || keyCode == UP) up = true;
  if (key == 's' || key == 'S' || keyCode == DOWN) down = true;
  if (key == 'd' || key == 'D' || keyCode == RIGHT) right = true;
  if (key == 'a' || key == 'A' || keyCode == LEFT) left = true;
}

void keyReleased() {
  if (key == 'w' || key == 'W' || keyCode == UP) up = false;
  if (key == 's' || key == 'S' || keyCode == DOWN) down = false;
  if (key == 'd' || key == 'D' || keyCode == RIGHT) right = false;
  if (key == 'a' || key == 'A' || keyCode == LEFT) left = false;
}
// ============================================================================
// MOUSE PRESSED - Maneja clicks del mouse
// ============================================================================
void mousePressed() {
  if (gameState == MENU) {
    // --- Botón de instrucciones (panel desplegable) ---
    float panelAncho = 420;
    float panelAlto = instruccionesAbiertas ? 180 : 50;
    float panelIzquierda = width/2 - panelAncho/2;
    float panelDerecha = width/2 + panelAncho/2;
    float panelArriba = height/2 - panelAlto/2;
    float panelAbajo = height/2 + panelAlto/2;

    // Click dentro del panel = abrir/cerrar instrucciones
    if (mouseX > panelIzquierda && mouseX < panelDerecha &&
      mouseY > panelArriba && mouseY < panelAbajo) {
      instruccionesAbiertas = !instruccionesAbiertas;
      return;  // Salir para no procesar otros clicks
    }

    // --- Botón JUGAR ---
    if (mouseX > width/2 - 100 && mouseX < width/2 + 100 &&
      mouseY > height/2 + 125 && mouseY < height/2 + 175) {
      startGame();
    }

    // --- Botón de configuración (esquina superior izquierda) ---
    if (mouseX < 70 && mouseY < 70) {
      gameState = playerElection;  // Ir a selección de personaje
    }
  } else if (gameState == GAME_OVER) {
    // --- Botón REINICIAR ---
    if (mouseX > width/2 - 100 && mouseX < width/2 + 100 &&
      mouseY > height/2 + 95 && mouseY < height/2 + 145) {
      startGame();
      contadorfinal=0;
    }
    // --- Botón MENÚ ---
    if (mouseX > width/2 - 100 && mouseX < width/2 + 100 &&
      mouseY > height/2 + 165 && mouseY < height/2 + 215) {
      gameState = MENU;
    }
  }
  // if(contadorfinal>1 && contadorfinal<90){
   // contadorfinal=100;
  //}
}
