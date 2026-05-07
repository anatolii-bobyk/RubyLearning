module CLI
  class GameMenu
    def initialize(name, difficulty)
      @name = name
      @engine = Services::GameEngine.new(difficulty)
    end

    def run
      until engine.won? || engine.lost?
        puts UI::Messages::ENTER_GUESS
        input = gets.strip.downcase

        case input
        when 'exit'
          puts UI::Messages::GOODBYE
          exit
        when 'hint'
          handle_hint
        else
          handle_guess(input)
        end
      end

      finish_game
    end

    private

    attr_reader :engine

    def handle_hint
      hint = engine.hint
      puts hint ? "Hint: #{hint}" : UI::Messages::NO_HINTS
    end

    def handle_guess(input)
      unless Validators::CodeValidator.valid?(input)
        puts UI::Messages::INVALID_COMMAND
        return
      end

      result = engine.guess(input.chars.map { |char| char.to_i })
      puts "Result: #{result}"
    end

    def finish_game
      if engine.won?
        puts UI::Messages::WIN
        puts engine.secret.to_s
        save_result
      else
        puts UI::Messages::LOSE
        puts engine.secret.to_s
      end
    end

    def save_result
      puts UI::Messages::SAVE_RESULT
      answer = gets.strip.downcase
      return unless answer == 'yes'

      result = Models::GameResult.new(
        name: @name,
        difficulty: engine.difficulty.name,
        attempts_total: engine.difficulty.attempts,
        attempts_used: engine.attempts_used,
        hints_total: engine.difficulty.hints,
        hints_used: engine.hints_used
      )

      Repositories::StatsRepository.new.save(result)
      puts UI::Messages::RESULT_SAVED
    end
  end
end