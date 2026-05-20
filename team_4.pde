

// ============================================================================
// SETUP - Se ejecuta UNA VEZ al iniciar el juego
// ============================================================================
void setup() {
  size(800, 600);  // Crear ventana de 800×600 píxeles
  MensajeFinalAlentador=loadImage("MensajeFinal.png");
  // --- Cargar imágenes de fondo ---
  fondoMenu = loadImage("FONDOMENU.png");
  fondoJuego = loadImage("FONDOJUEGO.png");

  // --- Cargar imágenes de balas (mensajes buenos y malos) ---
  balaBuena = loadImage("BALA_BUENA.PNG");
  balaMala = loadImage("BALA_MALA.PNG");

  // --- Cargar imágenes del escudo ---
  shieldImage = loadImage("shield.png");      // Ícono del escudo
  shieldBall = loadImage("shieldBall.png");   // Bola del escudo alrededor del jugador

  // --- Cargar imagen del título ---
  tituloImagen = loadImage("TITULO.png");

  // --- Cargar imagen de configuración ---
  configuracion = loadImage("configuracion.png");

  // --- Cargar sprites del jugador (16 en total) ---
  // Bucle anidado: para cada dirección (4), carga 4 frames de animación
  for (int dir = 0; dir < 4; dir++) {
    for (int frame = 0; frame < 4; frame++) {
      // Construye nombre: "Down_Frame1.png", "Down_Frame2.png", etc.
      String filename = directions[dir] + "_Frame" + (frame + 1) + ".png";
      int index = dir * 4 + frame;  // Convierte dirección+frame a índice (0-15)
      playerSprites[index] = loadImage(filename);
    }
  }

  // --- Inicializar jugador en el centro ---
  player = new Player(width/2, height/2);

  // --- Inicializar lista de mensajes ---
  messages = new ArrayList<Message>();

  // --- Posición del firewall (50 píxeles desde el borde derecho) ---
  firewallX = width - 50;

  // --- Crear y configurar la fuente ---
  gameFont = createFont("Arial", 24, true);
  textFont(gameFont);
}

// ============================================================================
// DRAW - Se ejecuta ~60 veces por segundo (cada frame)
// ============================================================================
void draw() {
  // IMPORTANTE: El fondo SIEMPRE se dibuja PRIMERO para limpiar la pantalla
  // Si no, se vería el rastro/estela de los objetos moviéndose

  rectMode(CORNER);  // Modo de rectángulos: coordenada = esquina superior izquierda

  // --- Dibujar fondo según el estado actual ---
  if (gameState == MENU || gameState == playerElection || gameState == backgroundElection) {
    // Fondo del menú (también usado en pantallas de selección)
    if (fondoMenu != null) {
      imageMode(CORNER);
      image(fondoMenu, 0, 0, width, height);  // Cubre toda la pantalla
    } else {
      background(20, 20, 35);  // Color azul oscuro por si falla la imagen
    }
  } else if (gameState == PLAYING || gameState == GAME_OVER) {
    // Fondo del juego (usado mientras se juega y en game over)
    if (fondoJuego != null) {
      imageMode(CORNER);
      image(fondoJuego, 0, 0, width, height);

    } else {
      background(20, 20, 35);
    }
  }

  // --- Ejecutar lógica y dibujar contenido según el estado ---
  switch(gameState) {
  case MENU:
    drawMenu();  // Mostrar menú principal
    break;
  case PLAYING:
    updateGame();  // Actualizar lógica del juego (movimiento, colisiones, etc.)
    drawGame();    // Dibujar elementos del juego
    break;
  case GAME_OVER:
   image(MensajeFinalAlentador,0,0,width,height);
   contadorfinal++;
   if(contadorfinal>100){
    image(fondoJuego, 0, 0, width, height);
    drawGameOver();}  // Mostrar pantalla de fin del juego
    break;
  case playerElection:
    drawPlayerElection();  // Mostrar selección de personaje
    break;
  case backgroundElection:
    draw_background_election();  // Mostrar selección de fondo
  }
}
