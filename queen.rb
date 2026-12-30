require_relative 'piece'
require_relative 'rook'
require_relative 'bishop'

QUEEN_MOVES = (ROOK_MOVES + BISHOP_MOVES).freeze

class Queen < Piece
  def possible_moves
    row, col = @current_position

    QUEEN_MOVES.map do |dr, dc|
      [row + dr, col + dc]
    end.select do |r, c|
      r.between?(0, 7) && c.between?(0, 7)
    end
  end

  def path_clear?(start_square, end_square, board)
    start_row, start_col = start_square
    end_row, end_col = end_square

    return false if start_square == end_square

    is_horizontal = start_row == end_row
    is_vertical = start_col == end_col
    is_diagonal = (end_row - start_row).abs == (end_col - start_col).abs

    return false unless is_horizontal || is_vertical || is_diagonal

    all_squares_covered = []

    if start_row == end_row
      # Horizontal movement
      if start_col > end_col
        end_col.upto(start_col) do |val|
          all_squares_covered.push([start_row, val])
        end
      else
        start_col.upto(end_col) do |val|
          all_squares_covered.push([start_row, val])
        end
      end

    elsif start_col == end_col
      # Vertical movement
      if start_row > end_row
        end_row.upto(start_row) do |val|
          all_squares_covered.push([val, start_col])
        end
      else
        start_row.upto(end_row) do |val|
          all_squares_covered.push([val, start_col])
        end
      end

    else
      # Diagonal movement
      row_direction = end_row > start_row ? 1 : -1
      col_direction = end_col > start_col ? 1 : -1

      (0..(end_row - start_row).abs).each do |step|
        all_squares_covered.push([
                                   start_row + (step * row_direction),
                                   start_col + (step * col_direction)
                                 ])
      end
    end

    all_squares_covered[0...-1].all? do |row, col|
      board[row][col].nil?
    end &&
      (
        board[end_row][end_col].nil? ||
        board[end_row][end_col].color != @color
      )
  end
end
