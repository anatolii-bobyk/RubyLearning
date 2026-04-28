module Services
  class LibraryStatistics
    def initialize(library)
      @library = library
    end

    def get_top_readers(quantity = 1)
      readers_with_books_count = get_readers_with_books_count

      get_models_top_positions(readers_with_books_count, quantity)
    end

    def get_most_popular_books(quantity = 1)
      books_with_readers_count = get_books_with_readers_count

      get_models_top_positions(books_with_readers_count, quantity)
    end

    def get_readers_of_most_popular_books_count(quantity = 3)
      most_popular_books = get_most_popular_books(quantity)

      readers = []

      @library.orders.each do |order|
        if most_popular_books.include?(order.book)
          readers << order.reader
        end
      end

      readers.uniq.count
    end

    private

    def get_readers_with_books_count
      grouped_readers = @library.orders.group_by do |order|
        order.reader
      end

      result = {}

      grouped_readers.each do |reader, orders|
        result[reader] = orders.count
      end

      result
    end

    def get_books_with_readers_count
      grouped_books = @library.orders.group_by do |order|
        order.book
      end

      result = {}

      grouped_books.each do |book, orders|
        result[book] = orders.count
      end

      result
    end

    def get_models_top_positions(all_models_positions_pairs, quantity)
      sorted_models_positions = all_models_positions_pairs.sort_by do |pair|
        count = pair[1]
        -count
      end

      top_models_positions = sorted_models_positions.first(quantity)

      result = []
      top_models_positions.each do |pair|
        result << pair[0]
      end

      result
    end
  end
end
