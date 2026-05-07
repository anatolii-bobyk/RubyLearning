module Services
  class GameEngine
    attr_reader :attempts_left, :difficulty, :secret

    def initialize(difficulty)
      @difficulty = difficulty
      @secret = CodeMaker.new.generate_secret_code
      @attempts_left = difficulty.attempts
      @won = false

      @hint_provider = HintProvider.new(@secret, difficulty.hints)
    end

    def guess(numbers)
      result = CodeChecker.new(secret, numbers).check_code
      @attempts_left -= 1
      @won = result == '++++'
      result
    end

    def hint
      @hint_provider.take
    end

    def won?
      @won
    end

    def lost?
      @attempts_left.zero? && !@won
    end

    def attempts_used
      difficulty.attempts - attempts_left
    end

    def hints_used
      difficulty.hints - @hint_provider.hints_left
    end
  end
end