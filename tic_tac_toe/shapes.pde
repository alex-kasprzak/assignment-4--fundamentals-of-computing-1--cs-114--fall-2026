void drawboard() {
    stroke(0);
    strokeWeight(5);

    for (int i = 1; i < BOARD_DIMENSION; i++) {
        float position = i * CELL_SIZE;

        line(position, 0, position, CANVAS_SIZE);
        line(0, position, CANVAS_SIZE, position);
    }
}