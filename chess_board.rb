require_relative 'piece'
require_relative 'bishop'
require_relative 'king'
require_relative 'knight'
require_relative 'pawn'
require_relative 'queen'
require_relative 'rook'

class ChessBoard
  attr_reader :board

  def initialize
    @board = starting_position
  end

  def starting_position
    empty_board = Array.new(8) { Array.new(8) }

    # Black pieces
    empty_board[0] = [
      Rook.new('Rook', 'black', [0, 0]),
      Knight.new('Knight', 'black', [0, 1]),
      Bishop.new('Bishop', 'black', [0, 2]),
      Queen.new('Queen', 'black', [0, 3]),
      King.new('King', 'black', [0, 4]),
      Bishop.new('Bishop', 'black', [0, 5]),
      Knight.new('Knight', 'black', [0, 6]),
      Rook.new('Rook', 'black', [0, 7])
    ]

    8.times do |col|
      empty_board[1][col] = Pawn.new('Pawn', 'black', [1, col])
    end

    # White pieces
    8.times do |col|
      empty_board[6][col] = Pawn.new('Pawn', 'white', [6, col])
    end

    empty_board[7] = [
      Rook.new('Rook', 'white', [7, 0]),
      Knight.new('Knight', 'white', [7, 1]),
      Bishop.new('Bishop', 'white', [7, 2]),
      Queen.new('Queen', 'white', [7, 3]),
      King.new('King', 'white', [7, 4]),
      Bishop.new('Bishop', 'white', [7, 5]),
      Knight.new('Knight', 'white', [7, 6]),
      Rook.new('Rook', 'white', [7, 7])
    ]

    empty_board
  end

  def print_board
    puts '    0    1    2    3    4    5    6    7'
    puts '  -----------------------------------------'

    @board.each_with_index do |row, row_index|
      print "#{row_index} |"

      row.each do |piece|
        if piece.nil?
          print ' --- |'
        else
          color_initial = piece.color[0].upcase
          piece_initials = piece.name[0, 2].upcase

          print " #{color_initial}#{piece_initials} |"
        end
      end

      puts
      puts '  -----------------------------------------'
    end
  end

  def move_piece
    puts "Enter the piece's current row"
    start_row = gets.chomp.to_i

    puts "Enter the piece's current column"
    start_col = gets.chomp.to_i

    puts "Enter the piece's destination row"
    end_row = gets.chomp.to_i

    puts "Enter the piece's destination column"
    end_col = gets.chomp.to_i

    if @board[start_row][start_col].nil?
      puts 'No piece at the square'
      print_board
    else
      piece = @board[start_row][start_col]
      start_position = [start_row, start_col]
      end_position = [end_row, end_col]

      if piece.possible_moves.include?(end_position)
        if piece.path_clear?(start_position, end_position, @board)
          @board[end_row][end_col] = piece
          @board[start_row][start_col] = nil
          piece.current_position = end_position

          print_board
        else
          puts 'Path is blocked or destination is occupied by your own piece.'
        end
      else
        puts 'Invalid movement for this piece.'
      end
    end
  end
end
