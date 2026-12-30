require_relative 'piece'

PAWN_MOVES_BLACK = [[1, 0], [1, 1], [1, -1]]
PAWN_MOVES_WHITE = [[-1, 0], [-1, -1], [-1, 1]]
class Pawn < Piece
  def initialize(name, color, position)
    super(name, color, position)
  end

  def possible_moves
    row, col = @current_position

    moves = if @color == 'white'
              PAWN_MOVES_WHITE
            elsif @color == 'black'
              PAWN_MOVES_BLACK
            else
              raise ArgumentError, 'Invalid pawn colour'
            end

    moves.map { |dr, dc| [dr + row, dc + col] }
         .select { |r, c| r.between?(0, 7) && c.between?(0, 7) }
  end

  def path_clear?(start_position, end_position, board)
    row, col = end_position
    target = board[row][col]

    dr = end_position[0] - start_position[0]
    dc = end_position[1] - start_position[1]

    if dc == 0 && dr != 0
      target.nil?
    elsif dc.abs == 1 && dr.abs == 1
      !target.nil? && target.color != @color
    else
      false
    end
  end
end
