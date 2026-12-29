require_relative 'piece'

KING_MOVES = [[1, 1], [1, -1], [-1, -1], [-1, 1],
              [0, 1], [0, -1], [1, 0], [-1, 0]]

class King < Piece
  def initialize(name, color, position)
    super(name, color, position)
  end

  def possible_moves
    row, col = @current_position

    KING_MOVES.map { |dr, dc| [dr + row, dc + col] }
              .select { |r, c| r.between?(0, 7) && c.between?(0, 7) }
  end

  def path_clear?(_start_position, end_position, board)
    row, col = end_position
    board[row][col].nil? || board[row][col].color != @color
  end
end
