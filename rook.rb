# frozen_string_literal: true

require_relative 'piece'

ROOK_MOVES = [
  [0, 1], [0, 2], [0, 3], [0, 4], [0, 5], [0, 6], [0, 7],
  [0, -1], [0, -2], [0, -3], [0, -4], [0, -5], [0, -6], [0, -7],
  [1, 0], [2, 0], [3, 0], [4, 0], [5, 0], [6, 0], [7, 0],
  [-1, 0], [-2, 0], [-3, 0], [-4, 0], [-5, 0], [-6, 0], [-7, 0]
].freeze

class Rook < Piece
  def initialize(name, color, position)
    super(name, color, position)
  end

  def possible_moves
    row, col = @current_position

    ROOK_MOVES.map { |dr, dc| [dr + row, dc + col] }
              .select { |r, c| r.between?(0, 7) && c.between?(0, 7) }
  end

  def path_clear?(start_position, end_position, board)
    start_row, start_col = start_position
    end_row, end_col = end_position
    return false if start_col != end_col && start_row != end_row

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

    elsif start_row < end_row
      # Vertical movement
      start_row.upto(end_row) do |val|
        all_squares_covered.push([val, start_col])
      end

    else
      # Vertical movement
      end_row.upto(start_row) do |val|
        all_squares_covered.push([val, start_col])
      end
    end

    all_squares_covered[0...-1].all? { |row, col| board[row][col].nil? } &&
      (board[end_row][end_col].nil? || board[end_row][end_col].color != @color)
  end
end
