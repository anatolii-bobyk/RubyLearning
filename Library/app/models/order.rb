module Models
  class Order
    include ValidationHelper

    attr_reader :book, :reader, :date

    def initialize(book:, reader:, date: Date.today)
      validate_instance!(book, Book)
      validate_instance!(reader, Reader)
      validate_instance!(date, Date)

      @book = book
      @reader = reader
      @date = date
    end
  end
end