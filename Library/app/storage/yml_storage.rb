require 'yaml'
require 'date'
require_relative '../library'
require_relative '../models/author'
require_relative '../models/book'
require_relative '../models/reader'
require_relative '../models/order'

module Storage
  class YmlStorage
    DEFAULT_FILE_PATH = 'data/library.yml'

    def self.save(library, path = DEFAULT_FILE_PATH)
      data = serialize(library)

      File.write(path, YAML.dump(data))
    end

    def self.load(path = DEFAULT_FILE_PATH)
      return Library.new unless File.exist?(path)

      data = YAML.load(File.read(path))
      deserialize(data)
    end

    class << self
      private

      def serialize(library)
        {
          authors: serialize_authors(library.authors),
          books: serialize_books(library.books, library.authors),
          readers: serialize_readers(library.readers),
          orders: serialize_orders(
            library.orders,
            library.books,
            library.readers
          )
        }
      end

      def serialize_authors(authors)
        authors.map do |author|
          {
            name: author.name,
            biography: author.biography
          }
        end
      end

      def serialize_books(books, authors)
        books.map do |book|
          {
            title: book.title,
            author_index: authors.index(book.author)
          }
        end
      end

      def serialize_readers(readers)
        readers.map do |reader|
          {
            name: reader.name,
            email: reader.email,
            city: reader.city,
            street: reader.street,
            house: reader.house
          }
        end
      end

      def serialize_orders(orders, books, readers)
        orders.map do |order|
          {
            book_index: books.index(order.book),
            reader_index: readers.index(order.reader),
            date: order.date.to_s
          }
        end
      end

      def deserialize(data)
        authors = data.fetch('authors', []).map do |attrs|
          Models::Author.new(
            name: attrs['name'],
            biography: attrs['biography']
          )
        end

        books = data.fetch('books', []).map do |attrs|
          Models::Book.new(
            title: attrs['title'],
            author: authors[attrs['author_index']]
          )
        end

        readers = data.fetch('readers', []).map do |attrs|
          Models::Reader.new(
            name: attrs['name'],
            email: attrs['email'],
            city: attrs['city'],
            street: attrs['street'],
            house: attrs['house']
          )
        end

        orders = data.fetch('orders', []).map do |attrs|
          Models::Order.new(
            book: books[attrs['book_index']],
            reader: readers[attrs['reader_index']],
            date: Date.parse(attrs['date'])
          )
        end

        Library.new(
          authors: authors,
          books: books,
          readers: readers,
          orders: orders
        )
      end
    end
  end
end