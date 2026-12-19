require_relative 'game'

game = Game.new

puts "\nHello"
puts "You are now playing the game of hangman."
puts "The computer will randomly sample a word of length 5 to 12 from a list, "
puts "\tand you have got 6 chances to guess letters not included in the word."
if !File.read(File.join(__dir__, "..", "data", "saved_game.json")).strip.empty?
  puts "Do you want to continue the saved game or start a new one? y/n"
  input = gets.strip.downcase
  if input == 'y'
    
  end
end

until game.end_game 
  game.show_round
  game.sample_word
  until game.end_round
    game.show_try
    game.show_result(game.get_guess)
  end
  if !game.end_game
    game.show_stats
    game.ask_continue
  end
end