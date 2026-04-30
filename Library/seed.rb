require 'faker'
require_relative 'app/autoload'

library = Storage::YmlStorage.load

# Authors
authors = Array.new(3) do
  author = Models::Author.new(
    name: Faker::Book.author,
    biography: Faker::Lorem.paragraph
  )

  library.add_author(author)
  author
end

# Books
books = Array.new(5) do
  book = Models::Book.new(
    title: Faker::Book.title,
    author: authors.sample
  )

  library.add_book(book)
  book
end

# Readers
readers = Array.new(4) do
  reader = Models::Reader.new(
    name: Faker::Name.name,
    email: Faker::Internet.email,
    city: Faker::Address.city,
    street: Faker::Address.street_name,
    house: rand(1..100)
  )

  library.add_reader(reader)
  reader
end

# Orders
6.times do
  library.add_order(
    Models::Order.new(
      book: books.sample,
      reader: readers.sample,
      date: Faker::Date.backward(days: 30)
    )
  )
end

Storage::YmlStorage.save(library)

library_statistics = Services::LibraryStatistics.new(library)

puts 'HERE IS THE LIBRARY STATISTICS'
puts "Top reader: #{library_statistics.get_top_readers}"
puts "Most popular book: #{library_statistics.get_most_popular_books}"
puts "Readers of top 3 popular books: #{library_statistics.get_readers_of_most_popular_books_count}"
