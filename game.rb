require_relative 'hangman'

class Game
  attr_reader :game, :attempts, :correct_char, :incorrect_char

  def self.start
    puts "Enter \"1\" to start new game or"
    puts "Enter \"2\" to load saved game!"
    
    choice = gets.chomp

    if choice == "2"
      loaded = Game.load_game
      
      if loaded
        loaded.play
      else
        puts "Sorry! Couldnt load previous game!"
        puts "Starting new game.."
        Game.new.play
      end
    else
      Game.new.play
    end
  end

  def initialize
    @game = Hangman.new()
    @attempts = 6
    @correct_char = []
    @incorrect_char = []
  end

  def get_input
    puts "Enter your guess (or type \"save\" to save & exit! ): "
    input = gets.chomp.downcase

    if input == "save"
      save_game
      puts "Saved game! Run again to continue!"
      exit
    end
    input
  end

  def save_game
    File.open("savegame.dat", "wb") do |file|
      Marshal.dump(self, file)
    end
    puts "File saved! Exiting.."
  end

  def self.load_game
    if File.exist?("savegame.dat")
      File.open("savegame.dat", "rb") do |file|
        Marshal.load(file)
      end
    else
      puts "No saved game file found!"
      nil
    end
  end

  def game_loop

    while @attempts != 0 do
      display
      input = get_input
      result = @game.check_input(input)

      if result
        @correct_char << input
        @game.unmask_word(result, input)
        if !@game.masked_word.include?("_")
          puts "YAYY!! YOU GOT IT!!"
          puts "It's #{@game.masked_word.join("")}"
          return
        end
      else
        @attempts -= 1
        @incorrect_char << input
      end
    end

    display
    puts "You Lost!"
    puts "The word is: #{@game.actual_word}"
  end

  def play
    game_loop
  end

  def display
    puts @game.masked_word.join(" ")
    puts "Attempts: #{@attempts}"
    puts "Correct letters: #{@correct_char.join(", ")}"
    puts "Incorrect letters: #{@incorrect_char.join(", ")}"
    puts ""
  end

end

Game.start