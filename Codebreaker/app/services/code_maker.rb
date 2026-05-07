module Services
  class CodeMaker
    CODE_LENGTH = 4
    MIN_DIGIT = 1
    MAX_DIGIT = 6

    def generate_secret_code
      Array.new(CODE_LENGTH) { rand(MIN_DIGIT..MAX_DIGIT) }
    end
  end
end