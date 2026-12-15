// The game board
int[] board;

// Game state
boolean gameOver = false;


// Initialize the board
void initializeBoard() {
  board = new int[TOTAL_SQUARES];

  for (int i = 0; i < TOTAL_SQUARES; i++) {
    board[i] = EMPTY;
  }

  println("Tic Tac Toe started!");
  println("You are O. Press keys 0-8 to select a square.");
}


// Handle keyboard input
void keyPressed() {

  // Check whether the game has ended.
  if (gameOver) {
    println("The game has ended.");
    return;
  }

  // Check whether the pressed key is valid.
  if (key < '0' || key > '8') {
    println("Incorrect key. Please press a number between 0 and 8.");
    return;
  }

  int square = key - '0';

  // Check whether the selected square is occupied.
  if (board[square] != EMPTY) {
    println("That square is already occupied. Choose another square.");
    return;
  }

  // User takes their turn.
  board[square] = USER;

  println("You selected square " + square + ".");

  // Check whether the user won.
  if (checkWinner(USER)) {
    println("You won!");
    gameOver = true;
    return;
  }

  // Check for a draw.
  if (isBoardFull()) {
    println("No one has won. The game is a draw.");
    gameOver = true;
    return;
  }

  // Computer takes its turn.
  computerTurn();

  // Check whether the computer won.
  if (checkWinner(COMPUTER)) {
    println("The computer won!");
    gameOver = true;
    return;
  }

  // Check for a draw after the computer's turn.
  if (isBoardFull()) {
    println("No one has won. The game is a draw.");
    gameOver = true;
    return;
  }

  println("The game is still in play.");
}


// Computer makes its move.
void computerTurn() {
  int square = chooseComputerMove();

  if (square != -1) {
    board[square] = COMPUTER;
    println("The computer selected square " + square + ".");
  }
}


// Choose the computer's next move.
int chooseComputerMove() {

  // First, see if the computer can win.
  int move = findWinningMove(COMPUTER);

  if (move != -1) {
    return move;
  }

  // Otherwise, block the user's winning move.
  move = findWinningMove(USER);

  if (move != -1) {
    return move;
  }

  // Take the center if it is available.
  if (board[4] == EMPTY) {
    return 4;
  }

  // Try the corners.
  int[] corners = {0, 2, 6, 8};

  for (int i = 0; i < corners.length; i++) {
    if (board[corners[i]] == EMPTY) {
      return corners[i];
    }
  }

  // Finally, try the edges.
  int[] edges = {1, 3, 5, 7};

  for (int i = 0; i < edges.length; i++) {
    if (board[edges[i]] == EMPTY) {
      return edges[i];
    }
  }

  return -1;
}


// Find a square that would allow a player to win.
int findWinningMove(int player) {

  for (int i = 0; i < TOTAL_SQUARES; i++) {

    if (board[i] == EMPTY) {

      // Temporarily place the player's mark.
      board[i] = player;

      boolean winningMove = checkWinner(player);

      // Restore the square.
      board[i] = EMPTY;

      if (winningMove) {
        return i;
      }
    }
  }

  return -1;
}


// Check whether a player has won.
boolean checkWinner(int player) {

  // Horizontal wins
  for (int row = 0; row < BOARD_SIZE; row++) {
    int start = row * BOARD_SIZE;

    if (board[start] == player &&
        board[start + 1] == player &&
        board[start + 2] == player) {
      return true;
    }
  }

  // Vertical wins
  for (int col = 0; col < BOARD_SIZE; col++) {

    if (board[col] == player &&
        board[col + 3] == player &&
        board[col + 6] == player) {
      return true;
    }
  }

  // Diagonal wins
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


// Check whether every square is occupied.
boolean isBoardFull() {

  for (int i = 0; i < TOTAL_SQUARES; i++) {
    if (board[i] == EMPTY) {
      return false;
    }
  }

  return true;
}
