def play
  position = 0
  while position < 10
    dice = rand(1..6)
    case dice
    when 5, 6
      position += 1
      puts "Tu avances d'une marche, tu es maintenant à la marche #{position}."
    when 1
      position -= 1 if position > 0
      puts "Tu descends d'une marche, tu es maintenant à la marche #{position}."
    else
      puts "Rien ne se passe, tu restes à la marche #{position}."
    end
  end
  puts "Bravo !!! Tu es arrivé à la 10ème marche 🎉"
end

def average_finish_time
  total_turns = 0
  games = 100

  games.times do
    position = 0
    turns = 0
    while position < 10
      dice = rand(1..6)
      case dice
      when 5, 6
        position += 1
      when 1
        position -= 1 if position > 0
      end
      turns += 1
    end
    total_turns += turns
  end

  puts "Nombre moyen de tours pour atteindre la 10ème marche : #{total_turns / games}"
end

def perform
  play
  average_finish_time
end

perform
