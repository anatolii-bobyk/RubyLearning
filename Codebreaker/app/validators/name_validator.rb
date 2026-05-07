module Validators
  class NameValidator
    MIN_LENGTH = 3
    MAX_LENGTH = 20

    def self.valid?(name)
      return false unless name.is_a?(String)

      name = name.strip
      name.length.between?(MIN_LENGTH, MAX_LENGTH)
    end
  end
end