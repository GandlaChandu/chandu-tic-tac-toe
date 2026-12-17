const WIN_LINES = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8],
  [0, 3, 6], [1, 4, 7], [2, 5, 8],
  [0, 4, 8], [2, 4, 6],
];

const cells = document.querySelectorAll(".cell");
const statusEl = document.getElementById("status");
const scoreEls = {
  X: document.getElementById("score-x"),
  O: document.getElementById("score-o"),
  draw: document.getElementById("score-draw"),
};
const scoreCards = {
  X: document.getElementById("score-card-x"),
  O: document.getElementById("score-card-o"),
};

let board = Array(9).fill(null);
let currentPlayer = "X";
let startingPlayer = "X";
let gameOver = false;
const scores = { X: 0, O: 0, draw: 0 };

function findWinner() {
  for (const line of WIN_LINES) {
    const [a, b, c] = line;
    if (board[a] && board[a] === board[b] && board[a] === board[c]) {
      return { player: board[a], line };
    }
  }
  return null;
}

function setStatus(text, isWin = false) {
  statusEl.textContent = text;
  statusEl.classList.toggle("win", isWin);
}

function updateTurnIndicator() {
  scoreCards.X.classList.toggle("active", !gameOver && currentPlayer === "X");
  scoreCards.O.classList.toggle("active", !gameOver && currentPlayer === "O");
}

function renderScores() {
  scoreEls.X.textContent = scores.X;
  scoreEls.O.textContent = scores.O;
  scoreEls.draw.textContent = scores.draw;
}

function endGame() {
  gameOver = true;
  cells.forEach((cell) => (cell.disabled = true));
  updateTurnIndicator();
}

function handleCellClick(event) {
  const cell = event.currentTarget;
  const index = Number(cell.dataset.index);
  if (gameOver || board[index]) return;

  board[index] = currentPlayer;
  cell.textContent = currentPlayer;
  cell.classList.add(currentPlayer.toLowerCase(), "placed");
  cell.disabled = true;

  const winner = findWinner();
  if (winner) {
    winner.line.forEach((i) => cells[i].classList.add("winner"));
    scores[winner.player] += 1;
    renderScores();
    setStatus(`Player ${winner.player} wins!`, true);
    endGame();
    return;
  }

  if (board.every(Boolean)) {
    scores.draw += 1;
    renderScores();
    setStatus("It's a draw!");
    endGame();
    return;
  }

  currentPlayer = currentPlayer === "X" ? "O" : "X";
  setStatus(`Player ${currentPlayer}'s turn`);
  updateTurnIndicator();
}

function newRound() {
  board = Array(9).fill(null);
  startingPlayer = startingPlayer === "X" ? "O" : "X";
  currentPlayer = startingPlayer;
  gameOver = false;
  cells.forEach((cell) => {
    cell.textContent = "";
    cell.className = "cell";
    cell.disabled = false;
  });
  setStatus(`Player ${currentPlayer}'s turn`);
  updateTurnIndicator();
}

function resetScores() {
  scores.X = 0;
  scores.O = 0;
  scores.draw = 0;
  renderScores();
  startingPlayer = "O";
  newRound();
}

cells.forEach((cell) => cell.addEventListener("click", handleCellClick));
document.getElementById("new-round").addEventListener("click", newRound);
document.getElementById("reset-scores").addEventListener("click", resetScores);

updateTurnIndicator();
