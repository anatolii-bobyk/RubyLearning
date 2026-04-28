require_relative 'app/library'
require_relative 'app/storage/yml_storage'
require_relative 'app/services/library_statistics'

library = Storage::YmlStorage.load

# Authors
orwell = Models::Author.new(
  name: 'George Orwell',
  biography: 'English novelist and essayist'
)

rowling = Models::Author.new(
  name: 'J. K. Rowling',
  biography: 'British author, best known for Harry Potter'
)

library.add_author(orwell)
library.add_author(rowling)

# Books
book_1984 = Models::Book.new(
  title: '1984',
  author: orwell
)

book_animal_farm = Models::Book.new(
  title: 'Animal Farm',
  author: orwell
)

book_hp = Models::Book.new(
  title: "Harry Potter and the Philosopher's Stone",
  author: rowling
)

library.add_book(book_1984)
library.add_book(book_animal_farm)
library.add_book(book_hp)

# Readers
john = Models::Reader.new(
  name: 'John Doe',
  email: 'john@example.com',
  city: 'Kyiv',
  street: 'Shevchenko',
  house: 10
)

mary = Models::Reader.new(
  name: 'Mary Smith',
  email: 'mary@example.com',
  city: 'Lviv',
  street: 'Franko',
  house: 15
)

library.add_reader(john)
library.add_reader(mary)

# Orders
library.add_order(
  Models::Order.new(
    book: book_1984,
    reader: john
  )
)

library.add_order(
  Models::Order.new(
    book: book_animal_farm,
    reader: john
  )
)

library.add_order(
  Models::Order.new(
    book: book_1984,
    reader: mary
  )
)

library.add_order(
  Models::Order.new(
    book: book_hp,
    reader: mary
  )
)

Storage::YmlStorage.save(library)

library_statistics = Services::LibraryStatistics.new(library)

puts 'HERE IS THE LIBRARY STATISTICS'
puts "Top reader: #{library_statistics.get_top_readers}"
puts "Most popular book: #{library_statistics.get_most_popular_books}"
puts "Readers of top 3 popular books: #{library_statistics.get_readers_of_most_popular_books_count}"
