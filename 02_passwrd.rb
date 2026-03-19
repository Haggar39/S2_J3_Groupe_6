def signup
  puts "Définis ton mot de passe :"
  print "> "
  return gets.chomp
end

def login(password)
  input = ""
  until input == password
    puts "Entre ton mot de passe :"
    print "> "
    input = gets.chomp
    puts "Mauvais mot de passe, réessaie !" if input != password
  end
end

def welcome_screen
  puts "Bienvenue dans ta zone secrète !"
  puts "Secret : Ramsès II adore les pyramides en losange."
end

def perform
  password = signup
  login(password)
  welcome_screen
end

perform
