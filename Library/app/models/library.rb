module Models
  class Library
    include ValidationHelper

    attr_reader :authors, :books, :readers, :orders

    def initialize(
      authors: [],
      books: [],
      readers: [],
      orders: []
    )
      @authors = authors
      @books = books
      @readers = readers
      @orders = orders
    end

    def add_author(author)
      validate_instance!(author, Models::Author)
      authors << author
    end

    def add_book(book)
      validate_instance!(book, Models::Book)
      books << book
    end

    def add_reader(reader)
      validate_instance!(reader, Models::Reader)
      readers << reader
    end

    def add_order(order)
      validate_instance!(order, Models::Order)
      orders << order
    end
  end
end