/**
 * SAFE WALL - Juego de Protección de Firewall
 * Controla a SAM para atrapar mensajes buenos y dejar pasar los malos
 *
 * CÓMO JUGAR:
 * - Mensajes VERDES (con check): ATRAPARLOS con SAM
 * - Mensajes ROJOS (con X): DEJARLOS PASAR a través del firewall
 * - Usa WASD o flechas para moverte
 * - Presiona Q para activar el escudo (dura 2 seg, cooldown 12 seg)
 */
 
boolean up, down, right, left;
 
PImage MensajeFinalAlentador;
int contadorfinal=0;
// ==================== ESTADOS DEL JUEGO ====================
// Cada número representa una "pantalla" diferente del juego
final int MENU = 0;           // Pantalla principal del menú
final int PLAYING = 1;        // Juego en curso
final int GAME_OVER = 2;      // Pantalla de fin del juego
final int playerElection = 3; // Pantalla para elegir personaje
final int backgroundElection = 4; // Pantalla para elegir fondo

int gameState = MENU;  // Estado actual del juego (empieza en el menú)

// ==================== PUNTUACIÓN Y DIFICULTAD ====================
int score = 0;           // Puntos actuales del jugador
int highScore = 0;       // Mejor puntuación alcanzada (se mantiene entre partidas)
int difficulty = 1;      // Nivel de dificultad (se calcula automáticamente)
int vida = 200;          // Vida del jugador (empieza en 200, si llega a 0 = Game Over)

// ==================== ESCUDO ====================
boolean shieldActive = false;  // true = escudo activado, false = escudo inactivo
int shieldTime;                // Momento en que se activó el escudo (para contar 2 seg)
int shieldCooldown = -12000;   // Momento del último uso (negativo para que esté disponible al inicio)
PImage shieldBall;             // Imagen de la bola del escudo cuando está activo
PImage shieldImage;            // Imagen del ícono del escudo en la UI

// ==================== JUGADOR (SAM) ====================
Player player;  // Objeto del jugador con posición, dirección y animación

// ==================== MENSAJajes (BALAS) ====================
ArrayList<Message> messages;  // Lista dinámica de mensajes que vuelan por la pantalla

// Mensajes para balas MALAS (rojas) - se eligen al azar cuando se crea una bala mala
String[] negativos = {
  "Eres raro", "Nadie te quiere", "Das pena", "Mejor no hables",
  "Siempre te equivocas", "Que ridiculo", "Callate", "No sirves para nada",
  "Todos se burlan de ti", "Que vergüenza ajena", "Eres un fracaso",
  "Nadie quiere estar contigo", "No encajas aqui", "Das cringe", "Eres inutil"
};

// Mensajes para balas BUENAS (verdes) - se eligen al azar cuando se crea una bala buena
String[] positivos = {
  "Tu puedes!", "No estas solo", "Eres capaz", "Confia en ti",
  "Sigue intentando", "Lo estas haciendo bien", "Animo!", "Eres fuerte",
  "Todo mejora", "Respira, tu puedes", "Cree en ti", "Vas bien",
  "Sigue asi", "Eres valioso"
};

// ==================== FIREWALL ====================
float firewallX;  // Posición X del firewall (lado derecho de la pantalla)

// ==================== SPRITES DEL JUGADOR ====================
PImage[] playerSprites = new PImage[16];  // 16 sprites: 4 direcciones × 4 frames de animación
int spriteWidth = 64;   // Ancho de cada sprite en píxeles
int spriteHeight = 64;  // Alto de cada sprite en píxeles

// Nombres de las direcciones para cargar los sprites:
// 0=Down (abajo), 1=Left (izquierda), 2=Right (derecha), 3=Up (arriba)
String[] directions = {"Down", "Left", "Right", "Up"};

// ==================== TIMING (TEMPORIZADORES) ====================
int lastMessageTime = 0;     // Último momento en que se creó un mensaje
int messageInterval = 2000;  // Tiempo entre mensajes en milisegundos (empieza en 2 seg)

// ==================== FUENTE ====================
PFont gameFont;  // Fuente del juego para los textos

// ==================== FONDOS ====================
PImage fondoMenu;   // Imagen de fondo para el menú principal
PImage fondoJuego;  // Imagen de fondo para cuando se está jugando

// ==================== IMÁGENES DE MENSAJES ====================
PImage balaBuena;  // Imagen para mensajes buenos (verde con check)
PImage balaMala;   // Imagen para mensajes malos (rojo con X)

// ==================== IMÁGENES DE UI ====================
PImage tituloImagen;       // Imagen del título "SAFE WALL"
PImage configuracion;      // Imagen del botón de configuración (engranaje)

// ==================== BOTÓN DE INSTRUCCIONES ====================
boolean instruccionesAbiertas = false;  // true = panel abierto, false = panel cerrado
