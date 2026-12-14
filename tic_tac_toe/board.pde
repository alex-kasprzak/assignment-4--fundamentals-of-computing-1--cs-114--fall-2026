char[][] gameBoard = new char[3][3];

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