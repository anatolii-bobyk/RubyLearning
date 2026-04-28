module Models
  class Author
    attr_accessor :name, :biography

    def initialize(name:, biography: nil)
      validate_name(name)

      @name = name
      @biography = biography
    end

    private

    def validate_name(name)
      return if name.is_a?(String) && !name.strip.empty?

      raise ArgumentError, 'Author name must be a non-empty String'
    end
  end
end

