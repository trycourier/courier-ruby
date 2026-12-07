# frozen_string_literal: true

module Courier
  module Models
    class FilterConfig < Courier::Internal::Type::BaseModel
      # @!attribute operator
      #   The operator for this filter. Use comparison operators (EQ, GT, LT, GTE, LTE,
      #   NEQ, EXISTS, INCLUDES, STARTS_WITH, ENDS_WITH, IS_BEFORE, IS_AFTER, OMIT) for
      #   single conditions, or logical operators (AND, OR) for nested filter groups.
      #
      #   @return [String]
      required :operator, String

      # @!attribute filters
      #   Nested filter rules to combine with AND/OR. Required for nested filter groups,
      #   not used for single filter conditions.
      #
      #   @return [Array<Courier::Models::FilterConfig>, nil]
      optional :filters, -> { Courier::Internal::Type::ArrayOf[Courier::FilterConfig] }

      # @!attribute path
      #   The attribute path from the user profile to filter on. Required for single
      #   filter conditions, not used for nested filter groups.
      #
      #   @return [String, nil]
      optional :path, String

      # @!attribute value
      #   The value to compare against: a string, number or boolean. Send numbers and
      #   booleans as JSON numbers and booleans, because `EQ` compares types too, so
      #   `"true"` doesn't match `true`. Required for single filter conditions, not used
      #   for nested filter groups.
      #
      #   @return [String, Float, Boolean, nil]
      optional :value, union: -> { Courier::FilterValue }

      # @!method initialize(operator:, filters: nil, path: nil, value: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::FilterConfig} for more details.
      #
      #   A filter rule that can be either a single condition (with path/value) or a
      #   nested group (with filters array). Use comparison operators (EQ, GT, etc.) for
      #   single conditions, and logical operators (AND, OR) for nested groups.
      #
      #   @param operator [String] The operator for this filter. Use comparison operators (EQ, GT, LT, GTE, LTE, N
      #
      #   @param filters [Array<Courier::Models::FilterConfig>] Nested filter rules to combine with AND/OR. Required for nested filter groups, n
      #
      #   @param path [String] The attribute path from the user profile to filter on. Required for single filt
      #
      #   @param value [String, Float, Boolean] The value to compare against: a string, number or boolean. Send numbers and bool
    end
  end
end
