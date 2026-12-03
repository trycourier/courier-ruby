# frozen_string_literal: true

module Courier
  module Models
    # @see Courier::Resources::Profiles#retrieve
    class ProfileRetrieveResponse < Courier::Internal::Type::BaseModel
      # @!attribute profile
      #
      #   @return [Hash{Symbol=>Object}]
      required :profile, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]

      # @!attribute preferences
      #   The legacy per-notification and per-category preferences: an object with
      #   `notifications` (keyed by notification template ID) and `categories` (keyed by
      #   category ID), or `{}` when none are set. Sends still apply them, and replacing
      #   the profile leaves them unchanged. Subscription topic preferences are at
      #   `GET /users/{user_id}/preferences`.
      #
      #   @return [Courier::Models::RecipientPreferences, nil]
      optional :preferences, -> { Courier::RecipientPreferences }, nil?: true

      # @!method initialize(profile:, preferences: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ProfileRetrieveResponse} for more details.
      #
      #   @param profile [Hash{Symbol=>Object}]
      #
      #   @param preferences [Courier::Models::RecipientPreferences, nil] The legacy per-notification and per-category preferences: an object with `notifi
    end
  end
end
