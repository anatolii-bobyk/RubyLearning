module Validators
  class CodeValidator
    CODE_FORMAT = /\A[1-6]{4}\z/

    def self.valid?(input)
      return false unless input.is_a?(String)

      input.match?(CODE_FORMAT)
    end
  end
end