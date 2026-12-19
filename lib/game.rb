require_relative 'hangman_image'
require_relative 'serializer'

class Game
  include Serializer

  attr_accessor :end_game, :end_round, :try, :round, :number_wrong, :already_correct_place, :try_hist, :target_word, :already_guessed
  LIBRARY = File.readlines(File.join(__dir__, "..", "data", "filtered.txt"), chomp: true)
  LETTERS = [*'a'..'z']

  def initialize
    @try = 0
    @round = 0
    @number_wrong = 0
    @already_correct_place = 0
    @end_round = false
    @end_game = false
    @try_hist = []
    @target_word = nil
    @already_guessed = []
  end

  def sample_word
    @target_word = LIBRARY.sample
    puts "The target word has been chosen."
    puts "The target word has #{@target_word.length} letters:\t" + "_" * @target_word.length
  end

  def get_guess
    while true 
      puts "Please enter a character that you think would be in the target word or type SAVE to save the game."
      input = gets.strip
      if input == "SAVE"
        return input
      end
      input = input.downcase
      if input.length > 1
        puts "Please enter just one character."
      elsif !LETTERS.include?(input)
        puts "Please enter a English character from a to z."
      elsif @already_guessed.include?(input)
        puts "Please enter a character not guessed yet."
      else
        @already_guessed.append(input)
        return input
      end
    end
  end

  def show_result(c)
    if c == "SAVE"
      @try -= 1
      @end_game = true
      @end_round = true
      save_game
      puts "Game saved"
      return
    end
    correct_place = @target_word.chars.reduce(0) { |sum, char| sum + (@already_guessed.include?(char) ? 1 : 0)}
    if correct_place == @already_correct_place
      @number_wrong += 1
      puts "I am sorry that the character you guessed is not in the target word."
      puts $hangman_image[@number_wrong]
      puts put_together
    else
      @already_correct_place = correct_place
      puts "The character you guessed is indeed in the target word."
      puts $hangman_image[@number_wrong]
      puts put_together
    end
    check_end_game
  end

  def put_together
    @target_word.chars.reduce([]) { |list, char| list.append(@already_guessed.include?(char) ? char : '_')}.join
  end

  def check_end_game
    puts "The number of places you guessed right is #{@already_correct_place}."
    if @number_wrong == 6
      puts "You have used up your 6 chances: YOU ARE HUNG."
      puts "The correct answer is #{@target_word}. :)"
      @end_round = true
      return
    end
    if @already_correct_place == @target_word.length
      @try_hist.append(@number_wrong)
      puts "Congratulations, you took #{@try}try/tries to guess the word."
      @end_round = true
      return
    end
    puts "The characters left are \t#{(LETTERS - @already_guessed).join}"
  end

  def show_try
    @try += 1
    puts "\nTry #{@try} (#{6 - @number_wrong} wrong try/tries left)"
  end

  def show_round
    if @try == 0
      @round += 1
    end
    @end_round = false
    puts "\n\n=========="
    puts "==Round#{@round}=="
    puts "=========="
  end

  def show_stats
    puts "\n\t=========="
    puts "\tUp to now you have played #{@round} rounds."
    puts "\tAmong them, you successfully guessed the right answer for #{@try_hist.length} times,"
    puts "\t\twith a rate of #{@try_hist.length / @round.to_f * 100}%."
    if @try_hist.length != 0
      puts "\tOn average, it takes you #{@try_hist.sum.fdiv(@try_hist.length)} wrong try/tries to guess the correct answer. "
    end
    puts "\t=========="
    @try = 0
    @number_wrong = 0
    @already_correct_place = 0
    @already_guessed = []
  end
  
  def ask_continue
    while true
      puts "Do you want to play another round? y/n"
      input = gets.strip.downcase
      case input
      when 'y' then break
      when 'n'
        puts "Do you want to save the game y/n"
        input = gets.strip.downcase
        case input
        when 'y' 
          save_game
          @end_game = true
          puts "Game saved"
          break
        when 'n' 
          @end_game = true
          puts "Game not saved"
          break
        end
      end
      puts "Please enter a valid answer: y/n"
    end
  end

  def intro_after_saving
    puts "\n=========="
    puts "Up to now you have played #{@round} rounds."
    puts "Among them, you successfully guessed the right answer for #{@try_hist.length} times,"
    puts "\twith a rate of #{@try_hist.length / @round.to_f * 100}%."
    if @try_hist.length != 0
      puts "On average, it takes you #{@try_hist.sum.fdiv(@try_hist.length)} wrong try/tries to guess the correct answer. "
    end
    puts "=========="
    if @try == 0
      puts "\nNext, you are on round #{@round + 1}."
    else
      puts "\nNext, you are on round #{@round}, try #{@try + 1}"
      puts "The current status of the word is #{put_together}, with length #{@target_word.length}."
      puts "In this round, you still have #{6 - @number_wrong} chances for wrong characters."
      puts $hangman_image[@number_wrong]
      puts "The characters left are \t#{(LETTERS - @already_guessed).join}"
    end
  end
end
