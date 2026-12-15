
int[] board;


boolean gameOver = false;


void initializeBoard() {
  board = new int[TOTAL_SQUARES];

  for (int i = 0; i < TOTAL_SQUARES; i++) {
    board[i] = EMPTY;
  }

  println("Tic Tac Toe started!");
  println("You are O. Press keys 0-8 to select a square.");
}


void keyPressed() {

  if (gameOver) {
    println("The game has ended.");
    return;
  }

  if (key < '0' || key > '8') {
    println("Incorrect key. Please press a number between 0 and 8.");
    return;
  }

  int square = key - '0';

  if (board[square] != EMPTY) {
    println("That square is already occupied. Choose another square.");
    return;
  }

  board[square] = USER;

  println("You selected square " + square + ".");

  if (checkWinner(USER)) {
    println("You won!");
    gameOver = true;
    return;
  }

  if (isBoardFull()) {
    println("No one has won. The game is a draw.");
    gameOver = true;
    return;
  }

  computerTurn();

  if (checkWinner(COMPUTER)) {
    println("The computer won!");
    gameOver = true;
    return;
  }

  if (isBoardFull()) {
    println("No one has won. The game is a draw.");
    gameOver = true;
    return;
  }

  println("The game is still in play.");
}


void computerTurn() {
  int square = chooseComputerMove();

  if (square != -1) {
    board[square] = COMPUTER;
    println("The computer selected square " + square + ".");
  }
}


int chooseComputerMove() {

  int move = findWinningMove(COMPUTER);

  if (move != -1) {
    return move;
  }

  move = findWinningMove(USER);

  if (move != -1) {
    return move;
  }

  if (board[4] == EMPTY) {
    return 4;
  }

  int[] corners = {0, 2, 6, 8};

  for (int i = 0; i < corners.length; i++) {
    if (board[corners[i]] == EMPTY) {
      return corners[i];
    }
  }

  int[] edges = {1, 3, 5, 7};

  for (int i = 0; i < edges.length; i++) {
    if (board[edges[i]] == EMPTY) {
      return edges[i];
    }
  }

  return -1;
}


int findWinningMove(int player) {

  for (int i = 0; i < TOTAL_SQUARES; i++) {

    if (board[i] == EMPTY) {

      board[i] = player;

      boolean winningMove = checkWinner(player);

      board[i] = EMPTY;

      if (winningMove) {
        return i;
      }
    }
  }

  return -1;
}


boolean checkWinner(int player) {

  for (int row = 0; row < BOARD_SIZE; row++) {
    int start = row * BOARD_SIZE;

    if (board[start] == player &&
        board[start + 1] == player &&
        board[start + 2] == player) {
      return true;
    }
  }

  for (int col = 0; col < BOARD_SIZE; col++) {

    if (board[col] == player &&
        board[col + 3] == player &&
        board[col + 6] == player) {
      return true;
    }
  }

  if (board[0] == player &&
      board[4] == player &&
      board[8] == player) {
    return true;
  }

  if (board[2] == player &&
      board[4] == player &&
      board[6] == player) {
    return true;
  }

  return false;
}


boolean isBoardFull() {

  for (int i = 0; i < TOTAL_SQUARES; i++) {
    if (board[i] == EMPTY) {
      return false;
    }
  }

  return true;
}
