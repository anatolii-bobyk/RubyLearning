module Models
  class Book
    include ValidationHelper

    attr_reader :title, :author

    def initialize(title:, author:)
      validate_string!(title, 'Book title')
      validate_instance!(author, Author)

      @title = title
      @author = author
    end
  end
end