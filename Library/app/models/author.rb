module Models
  class Author
    include ValidationHelper

    attr_reader :name, :biography

    def initialize(name:, biography: nil)
      validate_string!(name, 'Author name')

      @name = name
      @biography = biography
    end
  end
end

