require_relative 'models/author'
require_relative 'models/book'
require_relative 'models/reader'
require_relative 'models/order'

class Library
  attr_accessor :authors, :books, :readers, :orders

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
    validate_instance(author, Models::Author)
    authors << author
  end

  def add_book(book)
    validate_instance(book, Models::Book)
    books << book
  end

  def add_reader(reader)
    validate_instance(reader, Models::Reader)
    readers << reader
  end

  def add_order(order)
    validate_instance(order, Models::Order)
    orders << order
  end

  private

  def validate_instance(object, object_class)
    return if object.is_a?(object_class)

    raise ArgumentError, "Expected instance of #{object_class}"
  end
end