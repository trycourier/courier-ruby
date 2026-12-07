# frozen_string_literal: true

module Courier
  module Models
    class AudienceFilterConfig < Courier::Internal::Type::BaseModel
      # @!attribute filters
      #   Array of filter rules (single conditions or nested groups). Used for a group.
      #
      #   @return [Array<Courier::Models::FilterConfig>, nil]
      optional :filters, -> { Courier::Internal::Type::ArrayOf[Courier::FilterConfig] }

      # @!attribute operator
      #   For a group, the logical operator (AND/OR) combining the rules in `filters`.
      #   Required when `filters` contains more than one rule. If omitted, the top-level
      #   `operator` field on the request is used instead. For a single condition, a
      #   comparison operator such as `EQ` or `GT`.
      #
      #   @return [String, nil]
      optional :operator, String

      # @!attribute path
      #   The attribute path from the user profile to filter on. Used for a single
      #   condition.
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

      # @!method initialize(filters: nil, operator: nil, path: nil, value: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::AudienceFilterConfig} for more details.
      #
      #   The audience's filter: a group of rules (`operator` and `filters`), or a single
      #   condition (`operator`, `path` and `value`).
      #
      #   @param filters [Array<Courier::Models::FilterConfig>] Array of filter rules (single conditions or nested groups). Used for a group.
      #
      #   @param operator [String] For a group, the logical operator (AND/OR) combining the rules in `filters`. Req
      #
      #   @param path [String] The attribute path from the user profile to filter on. Used for a single conditi
      #
      #   @param value [String, Float, Boolean] The value to compare against: a string, number or boolean. Send numbers and bool
    end
  end
end
