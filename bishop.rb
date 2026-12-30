require_relative 'piece'

BISHOP_MOVES = [
  [1, 1], [2, 2], [3, 3], [4, 4], [5, 5], [6, 6], [7, 7],
  [-1, -1], [-2, -2], [-3, -3], [-4, -4], [-5, -5], [-6, -6], [-7, -7],
  [1, -1], [2, -2], [3, -3], [4, -4], [5, -5], [6, -6], [7, -7],
  [-1, 1], [-2, 2], [-3, 3], [-4, 4], [-5, 5], [-6, 6], [-7, 7]
].freeze

class Bishop < Piece
  def possible_moves
    row, col = @current_position

    BISHOP_MOVES.map { |dr, dc| [dr + row, dc + col] }
                .select { |r, c| r.between?(0, 7) && c.between?(0, 7) }
  end

  def path_clear?(start_square, end_square, board)
    return false if start_square == end_square

    start_row, start_col = start_square
    end_row, end_col = end_square

    return false unless (end_row - start_row).abs == (end_col - start_col).abs

    all_squares_covered = []

    if start_row > end_row && start_col > end_col
      end_row.upto(start_row) do |val|
        all_squares_covered.push([val, start_col - (start_row - val)])
      end
    elsif start_row > end_row && start_col < end_col
      end_row.upto(start_row) do |val|
        all_squares_covered.push([val, start_col + (start_row - val)])
      end

    # Down-left
    elsif start_row < end_row && start_col > end_col
      start_row.upto(end_row) do |val|
        all_squares_covered.push([val, start_col - (val - start_row)])
      end

    # Down-right
    elsif start_row < end_row && start_col < end_col
      start_row.upto(end_row) do |val|
        all_squares_covered.push([val, start_col + (val - start_row)])
      end
    end
    all_squares_covered[0...-1].all? { |row, col| board[row][col].nil? } &&
      (board[end_row][end_col].nil? || board[end_row][end_col].color != @color)
  end
end
