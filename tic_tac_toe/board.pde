char[][] gameBoard = new char[3][3];

boolean gameOver = false;
int numberOfMoves = 0;

void init() {
    gameBoard = new char[BOARD_DIMENSION][BOARD_DIMENSION];

    for (int row = 0; row < BOARD_DIMENSION; row++) {
        for (int col = 0; col < BOARD_DIMENSION; col++) {
            gameBoard[row][col] = EMPTY;
        }
    }
}


void drawMarks() {
    for (int row = 0; row < BOARD_DIMENSION; row++) {
        for (int col = 0; col < BOARD_DIMENSION; col++) {
            if (gameBoard[row][col] == COMPUTER) {
                drawX(row, col);
            } else if (gameBoard[row][col] == PLAYER) {
                drawO(row, col);
            }
        }
    }
}

void computerMove() {
    int[] availableMoves = new int[9];
    int availableCount = 0;

    for (int row = 0; row < 3; row++) {
        for (int col = 0; col < 3; col++) {
            if (gameBoard[row][col] == EMPTY) {
                availableMoves[availableCount] = row * 3 + col;
                availableCount++;
            }
        }
    }

    if (availableCount == 0) {
        return;
    }

    int randomIndex = (int) random(availableCount);
    int move = availableMoves[randomIndex];

    int row = move / 3;
    int col = move % 3;

    gameBoard[row][col] = COMPUTER;
}

boolean checkWin(char move) {
    for (int row = 0; row < 3; row++) {
        if (gameBoard[row][0] == move && gameBoard[row][1] == move && gameBoard[row][2] == move) {
            return true;
        }
    }

    for (int col = 0; col < 3; col++) {
        if (gameBoard[0][col] == move && gameBoard[1][col] == move && gameBoard[2][col] == move) {
            return true;
        }
    }

    if (gameBoard[0][0] == move && gameBoard[1][1] == move && gameBoard[2][2] == move) {
        return true;
    }

    if (gameBoard[0][2] == move && gameBoard[1][1] == move && gameBoard[2][0] == move) {
        return true;
    }

    return false;
}

boolean isDraw() {
    for (int row = 0; row < 3; row++) {
        for (int col = 0; col < 3; col++) {
            if (gameBoard[row][col] == EMPTY) {
                return false;
            }
        }
    }
    return true;
}


void handlePlayerInput(char pressedKey) {

  char command = Character.toLowerCase(pressedKey);

  if (command == 'r') {
    restartGame();
    return;
  }

  if (command == 'h') {
    printControls();
    return;
  }

  if (gameOver) {
    println("the game has ended press R to restart game");
    return;
  }

  if (pressedKey < '0' || pressedKey > '8') {
    println("press 0-8 to play, H for help, or R to restart.");
    return;
  }

  int square = pressedKey - '0';

  int row = square / 3;
  int col = square % 3;

  if (gameBoard[row][col] != EMPTY) {
    println("that square is taken");
    return;
  }

  gameBoard[row][col] = PLAYER;
  numberOfMoves++;

  println("you played O in square " + square);

  if (checkWin(PLAYER)) {
    gameOver = true;
    println("You win!");
    return;
  }

  if (isDraw()) {
    gameOver = true;
    println("no one wins");
    return;
  }

  computerMove();

  if (checkWin(COMPUTER)) {
    gameOver = true;
    println("computer wins!");
    return;
  }

  if (isDraw()) {
    gameOver = true;
    println("no one wins");
    return;
  }

}

void restartGame() {

  gameBoard = new char[3][3];

  for (int row = 0; row < 3; row++) {
    for (int col = 0; col < 3; col++) {
      gameBoard[row][col] = EMPTY;
    }
  }

  gameOver = false;
  numberOfMoves = 0;

  println("game restarted");

  computerMove();
}

void printControls() {
  println("TIC TAC TOE CONTROLS");
  println("0-8: mark a square");
  println("R: restart game");
  println("H: help (print controls)");
}
