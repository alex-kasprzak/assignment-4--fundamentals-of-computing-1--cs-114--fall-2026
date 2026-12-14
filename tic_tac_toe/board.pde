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