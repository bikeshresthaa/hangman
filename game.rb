require_relative 'hangman'

class Game
  attr_reader :game, :attempts

  def initialize
    @game = Hangman.new()
    @attempts = 6
  end

  def get_input
    puts "Enter your guess: "
    gets.chomp
  end

  def game_loop
    correct_char = []
    incorrect_char = []

    while @attempts != 0 do
      display(correct_char, incorrect_char)
      input = get_input
      result = @game.check_input(input)

      if result
        correct_char << input
        @game.unmask_word(result, input)
        if !@game.masked_word.include?("_")
          puts "YAYY!! YOU GOT IT!!"
          puts "It's #{@game.masked_word.join("")}"
          return
        end
      else
        @attempts -= 1
        incorrect_char << input
      end
    end

    display(correct_char, incorrect_char)
    puts "You Lost!"
    puts "The word is: #{@game.actual_word}"
  end

  def play
    game_loop
  end

  def display(correct_char, incorrect_char)
    puts @game.masked_word.join(" ")
    puts "Attempts: #{@attempts}"
    puts "Correct letters: #{correct_char.join(", ")}"
    puts "Incorrect letters: #{incorrect_char.join(", ")}"
    puts ""
  end

end

game = Game.new()
game.play 