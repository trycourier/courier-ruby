# frozen_string_literal: true

module Courier
  module Models
    module Users
      # @see Courier::Resources::Users::Tokens#add_multiple
      class TokenAddMultipleParams < Courier::Internal::Type::BaseModel
        extend Courier::Internal::Type::RequestParameters::Converter
        include Courier::Internal::Type::RequestParameters

        # @!attribute user_id
        #
        #   @return [String]
        required :user_id, String

        # @!attribute tokens
        #   Every device token the user should have after this call.
        #
        #   @return [Array<Courier::Models::Users::UserToken>]
        required :tokens, -> { Courier::Internal::Type::ArrayOf[Courier::Users::UserToken] }

        # @!method initialize(user_id:, tokens:, request_options: {})
        #   @param user_id [String]
        #
        #   @param tokens [Array<Courier::Models::Users::UserToken>] Every device token the user should have after this call.
        #
        #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
