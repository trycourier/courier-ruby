# typed: strong

module Courier
  module Models
    class BrandListParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Courier::BrandListParams, Courier::Internal::AnyHash)
        end

      # A unique identifier that allows for fetching the next set of brands.
      sig { returns(T.nilable(String)) }
      attr_accessor :cursor

      # The number of brands to return per page. Defaults to 100, which is also the
      # maximum.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      sig do
        params(
          cursor: T.nilable(String),
          limit: Integer,
          request_options: Courier::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # A unique identifier that allows for fetching the next set of brands.
        cursor: nil,
        # The number of brands to return per page. Defaults to 100, which is also the
        # maximum.
        limit: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            cursor: T.nilable(String),
            limit: Integer,
            request_options: Courier::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
