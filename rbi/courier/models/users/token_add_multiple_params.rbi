# typed: strong

module Courier
  module Models
    module Users
      class TokenAddMultipleParams < Courier::Internal::Type::BaseModel
        extend Courier::Internal::Type::RequestParameters::Converter
        include Courier::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Courier::Users::TokenAddMultipleParams,
              Courier::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :user_id

        # Every device token the user should have after this call.
        sig { returns(T::Array[Courier::Users::UserToken]) }
        attr_accessor :tokens

        sig do
          params(
            user_id: String,
            tokens: T::Array[Courier::Users::UserToken::OrHash],
            request_options: Courier::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          user_id:,
          # Every device token the user should have after this call.
          tokens:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              user_id: String,
              tokens: T::Array[Courier::Users::UserToken],
              request_options: Courier::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
