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