module UI
  module Messages
    WELCOME = 'Welcome to Codebreaker!'
    GOODBYE = 'Goodbye!'
    MAIN_MENU = <<~TEXT
      Please choose an option:
      - start
      - rules
      - stats
      - exit
    TEXT
    INVALID_COMMAND = 'Unexpected command. Please try again.'
    RULES = <<~TEXT
      Codebreaker rules:
      - Secret code has 4 digits
      - Each digit is between 1 and 6
      - + means correct digit in correct position
      - - means correct digit in wrong position
    TEXT
    ENTER_NAME = 'Enter your name:'
    INVALID_NAME = 'Invalid name. Name must be 3–20 characters long.'
    CHOOSE_DIFFICULTY = 'Choose difficulty: Easy, Medium, Hell'
    INVALID_DIFFICULTY = 'Invalid difficulty. Please choose again.'
    ENTER_GUESS = 'Enter your guess, or type "hint" or "exit":'
    NO_HINTS = 'No hints left.'
    WIN = 'You won!'
    LOSE = 'You lost!'
    SAVE_RESULT = 'Do you want to save your result? (yes/no)'
    RESULT_SAVED = 'Result saved.'
  end
end
