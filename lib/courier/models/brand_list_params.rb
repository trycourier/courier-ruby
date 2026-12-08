# frozen_string_literal: true

module Courier
  module Models
    # @see Courier::Resources::Brands#list
    class BrandListParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      # @!attribute cursor
      #   A unique identifier that allows for fetching the next set of brands.
      #
      #   @return [String, nil]
      optional :cursor, String, nil?: true

      # @!attribute limit
      #   The number of brands to return per page. Defaults to 100, which is also the
      #   maximum.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!method initialize(cursor: nil, limit: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::BrandListParams} for more details.
      #
      #   @param cursor [String, nil] A unique identifier that allows for fetching the next set of brands.
      #
      #   @param limit [Integer] The number of brands to return per page. Defaults to 100, which is also the maxi
      #
      #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
