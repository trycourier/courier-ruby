# typed: strong

module Courier
  module Models
    class AudienceFilterConfig < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::AudienceFilterConfig, Courier::Internal::AnyHash)
        end

      # Array of filter rules (single conditions or nested groups). Used for a group.
      sig { returns(T.nilable(T::Array[Courier::FilterConfig])) }
      attr_reader :filters

      sig { params(filters: T::Array[Courier::FilterConfig::OrHash]).void }
      attr_writer :filters

      # For a group, the logical operator (AND/OR) combining the rules in `filters`.
      # Required when `filters` contains more than one rule. If omitted, the top-level
      # `operator` field on the request is used instead. For a single condition, a
      # comparison operator such as `EQ` or `GT`.
      sig { returns(T.nilable(String)) }
      attr_reader :operator

      sig { params(operator: String).void }
      attr_writer :operator

      # The attribute path from the user profile to filter on. Used for a single
      # condition.
      sig { returns(T.nilable(String)) }
      attr_reader :path

      sig { params(path: String).void }
      attr_writer :path

      # The value to compare against: a string, number or boolean. Send numbers and
      # booleans as JSON numbers and booleans, because `EQ` compares types too, so
      # `"true"` doesn't match `true`. Required for single filter conditions, not used
      # for nested filter groups.
      sig { returns(T.nilable(Courier::FilterValue::Variants)) }
      attr_reader :value

      sig { params(value: Courier::FilterValue::Variants).void }
      attr_writer :value

      # The audience's filter: a group of rules (`operator` and `filters`), or a single
      # condition (`operator`, `path` and `value`).
      sig do
        params(
          filters: T::Array[Courier::FilterConfig::OrHash],
          operator: String,
          path: String,
          value: Courier::FilterValue::Variants
        ).returns(T.attached_class)
      end
      def self.new(
        # Array of filter rules (single conditions or nested groups). Used for a group.
        filters: nil,
        # For a group, the logical operator (AND/OR) combining the rules in `filters`.
        # Required when `filters` contains more than one rule. If omitted, the top-level
        # `operator` field on the request is used instead. For a single condition, a
        # comparison operator such as `EQ` or `GT`.
        operator: nil,
        # The attribute path from the user profile to filter on. Used for a single
        # condition.
        path: nil,
        # The value to compare against: a string, number or boolean. Send numbers and
        # booleans as JSON numbers and booleans, because `EQ` compares types too, so
        # `"true"` doesn't match `true`. Required for single filter conditions, not used
        # for nested filter groups.
        value: nil
      )
      end

      sig do
        override.returns(
          {
            filters: T::Array[Courier::FilterConfig],
            operator: String,
            path: String,
            value: Courier::FilterValue::Variants
          }
        )
      end
      def to_hash
      end
    end
  end
end
