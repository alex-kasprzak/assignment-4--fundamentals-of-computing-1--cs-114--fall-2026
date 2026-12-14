void setup() {
  size(500, 500);
  init();
  computerMove();
}

void draw() {
  background(255);
  drawboard();
  drawMarks();
}

void keyPressed() {
  int square = key - '0';

  if (square >= 0 && square <= 8) {
    int row = square / BOARD_DIMENSION;
    int col = square % BOARD_DIMENSION;

    if (gameBoard[row][col] == EMPTY) {
      gameBoard[row][col] = PLAYER;

      computerMove();
    }
  }
}