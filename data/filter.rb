File.foreach('google-10000-english-no-swears.txt', chomp: true) do |line| 
  if line.length >= 5 && line.length <= 12
    File.open('filtered.txt', 'a') do |file|
      file.puts line
    end
  end
end