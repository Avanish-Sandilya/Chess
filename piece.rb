class Piece
  attr_reader :name, :color
  attr_accessor :current_position

  def initialize(name, color, initial_position)
    @name = name
    @color = color
    @current_position = initial_position
  end

  def possible_moves
    raise NotImplementedError
  end

  def path_clear?(start_position, end_position, board)
    raise NotImplementedError
  end
end
