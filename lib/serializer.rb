require 'json'

module Serializer
  def save_game
    data = {
      try: try,
      round: round,
      number_wrong: number_wrong,
      already_correct_place: already_correct_place,
      target_word: target_word,
      already_guessed: already_guessed,
    }
    File.open(File.join(__dir__, "..", "data", "saved_game.json"), "w") do |file|
      file.write(JSON.dump(data))
    end
  end

  def unsave_game
    File.open(File.join(__dir__, "..", "data", "saved_game.json"), "w") do |file|
      file.write('')
    end
  end

  def load_game
    
  end
end