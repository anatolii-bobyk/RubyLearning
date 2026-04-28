require_relative 'author'

module Models
  class Book
    attr_accessor :title, :author

    def initialize(title:, author:)
      validate_title(title)
      validate_author(author)

      @title = title
      @author = author
    end

    private

    def validate_title(title)
      return if title.is_a?(String) && !title.strip.empty?

      raise ArgumentError, 'Book title must be a non-empty String'
    end

    def validate_author(author)
      return if author.is_a?(Author)

      raise ArgumentError, 'Author must be an instance of Author class'
    end
  end
end