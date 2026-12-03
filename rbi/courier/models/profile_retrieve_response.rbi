# typed: strong

module Courier
  module Models
    class ProfileRetrieveResponse < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Courier::Models::ProfileRetrieveResponse,
            Courier::Internal::AnyHash
          )
        end

      sig { returns(T::Hash[Symbol, T.anything]) }
      attr_accessor :profile

      # The legacy per-notification and per-category preferences: an object with
      # `notifications` (keyed by notification template ID) and `categories` (keyed by
      # category ID), or `{}` when none are set. Sends still apply them, and replacing
      # the profile leaves them unchanged. Subscription topic preferences are at
      # `GET /users/{user_id}/preferences`.
      sig { returns(T.nilable(Courier::RecipientPreferences)) }
      attr_reader :preferences

      sig do
        params(
          preferences: T.nilable(Courier::RecipientPreferences::OrHash)
        ).void
      end
      attr_writer :preferences

      sig do
        params(
          profile: T::Hash[Symbol, T.anything],
          preferences: T.nilable(Courier::RecipientPreferences::OrHash)
        ).returns(T.attached_class)
      end
      def self.new(
        profile:,
        # The legacy per-notification and per-category preferences: an object with
        # `notifications` (keyed by notification template ID) and `categories` (keyed by
        # category ID), or `{}` when none are set. Sends still apply them, and replacing
        # the profile leaves them unchanged. Subscription topic preferences are at
        # `GET /users/{user_id}/preferences`.
        preferences: nil
      )
      end

      sig do
        override.returns(
          {
            profile: T::Hash[Symbol, T.anything],
            preferences: T.nilable(Courier::RecipientPreferences)
          }
        )
      end
      def to_hash
      end
    end
  end
end
