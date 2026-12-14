void drawboard() {
    stroke(0);
    strokeWeight(5);

    for (int i = 1; i < BOARD_DIMENSION; i++) {
        float position = i * CELL_SIZE;

        line(position, 0, position, CANVAS_SIZE);
        line(0, position, CANVAS_SIZE, position);
    }
}

void drawX(int row, int col) {
    float left = col * CELL_SIZE + PADDING;
    float right = (col + 1) * CELL_SIZE - PADDING;

    float top = row * CELL_SIZE + PADDING;
    float bottom = (row + 1) * CELL_SIZE - PADDING;

    stroke(0);
    strokeWeight(LINE_WEIGHT);

    line(left, top, right, bottom);
    line(right, top, left, bottom);
}

void drawO(int row, int col) {
    float centerX = (col + 0.5) * CELL_SIZE;
    float centerY = (row + 0.5)  * CELL_SIZE;

    float diameter = CELL_SIZE - (2 * PADDING);

    noFill();
    stroke(0);
    strokeWeight(LINE_WEIGHT);

    ellipse(centerX, centerY, diameter, diameter);
}