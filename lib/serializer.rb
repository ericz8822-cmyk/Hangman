require 'json'

module Serializer
  def save_game
    data = {}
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