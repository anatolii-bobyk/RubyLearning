module Services
  class HintProvider

    attr_reader :hints_left

    def initialize(secret, total_hints)
      @available_digits = secret.uniq.shuffle
      @hints_left = total_hints
      @used_hints = 0
    end

    def take
      return nil if hints_left.zero?

      @hints_left -= 1
      @available_digits.shift
    end
  end
end