module Services
  class CodeChecker
    attr_reader :secret, :guess

    def initialize(secret, guess)
      @secret = secret.dup
      @guess = guess.dup
    end

    def check_code
      pluses = count_pluses
      minuses = count_minuses

      '+' * pluses + '-' * minuses
    end

    private

    def count_pluses
      pluses = 0

      secret.each_index do |index|
        next unless secret[index] == guess[index]

        pluses += 1
        secret[index] = nil
        guess[index] = nil
      end

      pluses
    end

    def count_minuses
      minuses = 0

      guess.each do |digit|
        next unless digit && secret.include?(digit)

        minuses += 1
        secret[secret.index(digit)] = nil
      end

      minuses
    end

  end
end
