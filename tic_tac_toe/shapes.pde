void drawBoard() {
  stroke(0);
  strokeWeight(LINE_WEIGHT);

  // Vertical lines
  line(166.67, 0, 166.67, CANVAS_HEIGHT);
  line(333.33, 0, 333.33, CANVAS_HEIGHT);

  // Horizontal lines
  line(0, 166.67, CANVAS_WIDTH, 166.67);
  line(0, 333.33, CANVAS_WIDTH, 333.33);
}


void drawX(int square) {
  float x = (square % BOARD_SIZE) * (CANVAS_WIDTH / 3.0);
  float y = (square / BOARD_SIZE) * (CANVAS_HEIGHT / 3.0);

  stroke(200, 30, 30);
  strokeWeight(8);

  line(
    x + MARK_PADDING,
    y + MARK_PADDING,
    x + CANVAS_WIDTH / 3.0 - MARK_PADDING,
    y + CANVAS_HEIGHT / 3.0 - MARK_PADDING
  );

  line(
    x + CANVAS_WIDTH / 3.0 - MARK_PADDING,
    y + MARK_PADDING,
    x + MARK_PADDING,
    y + CANVAS_HEIGHT / 3.0 - MARK_PADDING
  );
}


void drawO(int square) {
  float x = (square % BOARD_SIZE) * (CANVAS_WIDTH / 3.0);
  float y = (square / BOARD_SIZE) * (CANVAS_HEIGHT / 3.0);

  noFill();
  stroke(30, 80, 200);
  strokeWeight(8);

  ellipse(
    x + CANVAS_WIDTH / 6.0,
    y + CANVAS_HEIGHT / 6.0,
    CANVAS_WIDTH / 3.0 - MARK_PADDING * 2,
    CANVAS_HEIGHT / 3.0 - MARK_PADDING * 2
  );
}


void drawMarks() {
  for (int i = 0; i < TOTAL_SQUARES; i++) {
    if (board[i] == COMPUTER) {
      drawX(i);
    } else if (board[i] == USER) {
      drawO(i);
    }
  }
}
