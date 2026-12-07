# typed: strong

module Courier
  module Models
    # The value to compare against: a string, number or boolean. Send numbers and
    # booleans as JSON numbers and booleans, because `EQ` compares types too, so
    # `"true"` doesn't match `true`. Required for single filter conditions, not used
    # for nested filter groups.
    module FilterValue
      extend Courier::Internal::Type::Union

      Variants = T.type_alias { T.any(String, Float, T::Boolean) }

      sig { override.returns(T::Array[Courier::FilterValue::Variants]) }
      def self.variants
      end
    end
  end
end
