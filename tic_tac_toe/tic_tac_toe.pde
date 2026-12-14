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
  handlePlayerInput(key);
}
