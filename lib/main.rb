require_relative 'main'

game = Game.new

puts "Hello"
puts "You are now playing the game of hangman."
puts "The computer will randomly sample a word of length 5 to 7 from a list, "
puts "\tand you have got 6 chances to guess letters not included in the word."
if !File.empty?(File.join(__dir__, "..", "saved_game.json"))
  puts "Do you want to continue the saved game or start a new one? y/n"
  input = gets.strip.downcase
  if input == 'y'
    
  end
end

game.end_game = false
game.end_round = false
until game.end_game 
  game.show_round
  until game.end_round?
    game.show_try
    game.show_result(game.get_guess)
  end
  game.show_stats
  game.ask_continue
end