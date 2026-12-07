# frozen_string_literal: true

module Courier
  module Models
    # @see Courier::Resources::Audiences#update
    class AudienceUpdateParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      # @!attribute audience_id
      #
      #   @return [String]
      required :audience_id, String

      # @!attribute description
      #   A description of the audience
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute filter
      #   The audience's filter: a group of rules (`operator` and `filters`), or a single
      #   condition (`operator`, `path` and `value`).
      #
      #   @return [Courier::Models::AudienceFilterConfig, nil]
      optional :filter, -> { Courier::AudienceFilterConfig }, nil?: true

      # @!attribute name
      #   The name of the audience
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute operator
      #   The logical operator (AND/OR) combining the top-level `filter.filters`.
      #   Convenience alias for `filter.operator`: if set, it is applied to the top-level
      #   filter group. Prefer setting `operator` directly inside `filter`.
      #
      #   @return [Symbol, Courier::Models::AudienceUpdateParams::Operator, nil]
      optional :operator, enum: -> { Courier::AudienceUpdateParams::Operator }, nil?: true

      # @!method initialize(audience_id:, description: nil, filter: nil, name: nil, operator: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::AudienceUpdateParams} for more details.
      #
      #   @param audience_id [String]
      #
      #   @param description [String, nil] A description of the audience
      #
      #   @param filter [Courier::Models::AudienceFilterConfig, nil] The audience's filter: a group of rules (`operator` and `filters`), or a single
      #
      #   @param name [String, nil] The name of the audience
      #
      #   @param operator [Symbol, Courier::Models::AudienceUpdateParams::Operator, nil] The logical operator (AND/OR) combining the top-level `filter.filters`. Convenie
      #
      #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]

      # The logical operator (AND/OR) combining the top-level `filter.filters`.
      # Convenience alias for `filter.operator`: if set, it is applied to the top-level
      # filter group. Prefer setting `operator` directly inside `filter`.
      module Operator
        extend Courier::Internal::Type::Enum

        AND = :AND
        OR = :OR

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
