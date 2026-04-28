require 'date'
require_relative 'book'
require_relative 'reader'

module Models
  class Order
    attr_accessor :book, :reader, :date

    def initialize(book:, reader:, date: Date.today)
      validate_book(book)
      validate_reader(reader)
      validate_date(date)

      @book = book
      @reader = reader
      @date = date
    end

    private

    def validate_book(book)
      return if book.is_a?(Book)

      raise ArgumentError, 'Book must be an instance of Book class'
    end

    def validate_reader(reader)
      return if reader.is_a?(Reader)

      raise ArgumentError, 'Reader must be an instance of Reader class'
    end

    def validate_date(date)
      return if date.is_a?(Date)

      raise ArgumentError, 'Date must be an instance of Date'
    end
  end
end