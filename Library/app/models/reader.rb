module Models
  class Reader
    attr_accessor :name, :email, :city, :street, :house

    def initialize(name:, email:, city:, street:, house:)
      validate_field(name, 'Name')
      validate_field(email, 'Email')
      validate_field(city, 'City')
      validate_field(street, 'Street')
      validate_house(house)

      @name = name
      @email = email
      @city = city
      @street = street
      @house = house
    end

    private

    def validate_field(value, field_name)
      return if value.is_a?(String) && !value.strip.empty?

      raise ArgumentError, "#{field_name} must be a non-empty String"
    end

    def validate_house(house)
      return if house.is_a?(Integer) && house.positive?

      raise ArgumentError, 'House must be a positive Integer'
    end
  end
end