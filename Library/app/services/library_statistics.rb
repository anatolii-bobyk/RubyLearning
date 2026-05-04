module Services
  class LibraryStatistics
    def initialize(library)
      @library = library
    end

    def get_top_readers(quantity = 1)
      get_models_top_positions(quantity) { |order| order.reader }
    end

    def get_most_popular_books(quantity = 1)
      get_models_top_positions(quantity) { |order| order.book }
    end

    def get_readers_of_most_popular_books_count(quantity = 3)
      most_popular_books = get_most_popular_books(quantity)

      @library.orders
              .select { |order| most_popular_books.include?(order.book) }
              .map { |order| order.reader }
              .uniq
              .count
    end

    private

    def get_models_top_positions(quantity)
      grouped_models = @library.orders.group_by { |order| yield(order) }

      grouped_models
        .transform_values { |orders| orders.count }
        .sort_by { |_model, count| -count }
        .first(quantity)
        .map { |model, _count| model }
    end
  end
end
