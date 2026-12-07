# frozen_string_literal: true

module Courier
  module Models
    # The value to compare against: a string, number or boolean. Send numbers and
    # booleans as JSON numbers and booleans, because `EQ` compares types too, so
    # `"true"` doesn't match `true`. Required for single filter conditions, not used
    # for nested filter groups.
    module FilterValue
      extend Courier::Internal::Type::Union

      variant String

      variant Float

      variant Courier::Internal::Type::Boolean

      # @!method self.variants
      #   @return [Array(String, Float, Boolean)]
    end
  end
end
