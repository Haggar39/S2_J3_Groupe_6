def half_pyramid(height)
  height.times do |i|
    puts " " * (height - i - 1) + "#" * (2 * i + 1)
  end
end

def full_pyramid(height)
  puts "Salut, bienvenue dans ma super pyramide ! Combien d'étages veux-tu ?"
  print "> "
  height = gets.chomp.to_i

  height.times do |i|
    puts " " * (height - i - 1) + "#" * (2 * i + 1)
  end
end

def wtf_pyramid
  puts "Salut, bienvenue dans ma super pyramide ! Combien d'étages veux-tu ? (Choisis un nombre impair)"
  print "> "
  height = gets.chomp.to_i

  if height.even?
    puts "Désolé, le nombre d'étages doit être impair !"
    return
  end

  (0..height / 2).each do |i|
    puts " " * (height / 2 - i) + "#" * (2 * i + 1)
  end

  (height / 2 - 1).downto(0) do |i|
    puts " " * (height / 2 - i) + "#" * (2 * i + 1)
  end
end