module CLI
  class MainMenu
    def run
      loop do
        puts UI::Messages::MAIN_MENU
        input = gets.strip.downcase

        case input
        when 'start'
          start_game
        when 'rules'
          puts UI::Messages::RULES
        when 'stats'
          show_stats
        when 'exit'
          puts UI::Messages::GOODBYE
          exit
        else
          puts UI::Messages::INVALID_COMMAND
        end
      end
    end

    private

    def start_game
      gamer_name = ask_name
      chosen_difficulty = ask_difficulty
      GameMenu.new(gamer_name, chosen_difficulty).run
    end

    def ask_name
      loop do
        puts UI::Messages::ENTER_NAME
        name = gets.strip
        return name if Validators::NameValidator.valid?(name)

        puts UI::Messages::INVALID_NAME
      end
    end

    def ask_difficulty
      loop do
        puts UI::Messages::CHOOSE_DIFFICULTY
        input = gets.strip

        difficulty = Models::Difficulty.find_by_name(input)
        return difficulty if difficulty

        puts UI::Messages::INVALID_DIFFICULTY
      end
    end

    def show_stats
      stats = Repositories::StatsRepository.new.sorted

      puts format(
             "%-6s %-15s %-10s %-15s %-15s %-12s %-12s",
             'Rate', 'Name', 'Difficulty',
             'Attempts(T)', 'Attempts(U)',
             'Hints(T)', 'Hints(U)'
           )

      stats.each_with_index do |stat, index|
        puts format(
               "%-6s %-15s %-10s %-15s %-15s %-12s %-12s",
               index + 1, stat.name, stat.difficulty,
               stat.attempts_total, stat.attempts_used,
               stat.hints_total, stat.hints_used
             )
      end
    end
  end
end