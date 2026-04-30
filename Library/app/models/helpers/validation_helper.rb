module Models
  module ValidationHelper
    private

    def valid_string?(value)
      value.is_a?(String) && !value.strip.empty?
    end

    def validate_string!(value, field_name)
      return if valid_string?(value)

      raise ArgumentError, "#{field_name} must be a non-empty String"
    end

    def valid_positive_integer?(value)
      value.is_a?(Integer) && value.positive?
    end

    def validate_positive_integer!(value, field_name)
      return if valid_positive_integer?(value)

      raise ArgumentError, "#{field_name} must be a positive Integer"
    end

    def valid_instance?(object, object_class)
      object.is_a?(object_class)
    end

    def validate_instance!(object, object_class)
      return if valid_instance?(object, object_class)

      raise ArgumentError, "Expected instance of #{object_class}"
    end
  end
end