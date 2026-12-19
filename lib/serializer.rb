require 'json'

module Serializer
  def save_game
    data = {
      try: try,
      round: round,
      number_wrong: number_wrong,
      already_correct_place: already_correct_place,
      try_hist: try_hist,
      target_word: target_word,
      already_guessed: already_guessed,
    }
    File.open(File.join(__dir__, "..", "data", "saved_game.json"), "w") do |file|
      JSON.dump(data, file)
    end
  end

  def unsave_game
    File.open(File.join(__dir__, "..", "data", "saved_game.json"), "w") do |file|
      file.write('')
    end
  end

  def load_game
    data = deserialize
    @try = data["try"]
    @round = data["round"]
    @number_wrong = data["number_wrong"]
    @already_correct_place = data["already_correct_place"]
    @try_hist = data["try_hist"]
    @target_word = data["target_word"]
    @already_guessed = data["already_guessed"]
  end

  def deserialize
    data = File.read(File.join(__dir__, "..", "data", "saved_game.json"))
    JSON.parse(data)
  end
end