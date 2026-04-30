module Models
  class Reader
    include ValidationHelper

    attr_reader :name, :email, :city, :street, :house

    def initialize(name:, email:, city:, street:, house:)
      validate_string!(name, 'Name')
      validate_string!(email, 'Email')
      validate_string!(city, 'City')
      validate_string!(street, 'Street')
      validate_positive_integer!(house, 'House')

      @name = name
      @email = email
      @city = city
      @street = street
      @house = house
    end
  end
end