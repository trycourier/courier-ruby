# frozen_string_literal: true

module Courier
  module Models
    class JourneyVersionItem < Courier::Internal::Type::BaseModel
      # @!attribute created
      #   When the journey was created, in epoch milliseconds. It's the same on every
      #   version, so use `published` for when this version went live.
      #
      #   @return [Integer, nil]
      required :created, Integer, nil?: true

      # @!attribute creator
      #
      #   @return [String, nil]
      required :creator, String, nil?: true

      # @!attribute name
      #
      #   @return [String]
      required :name, String

      # @!attribute published
      #   When this version was published, in epoch milliseconds.
      #
      #   @return [Integer, nil]
      required :published, Integer, nil?: true

      # @!attribute version
      #   The version id, such as `v2`. Pass it to publish to roll back to this version.
      #
      #   @return [String]
      required :version, String

      # @!method initialize(created:, creator:, name:, published:, version:)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::JourneyVersionItem} for more details.
      #
      #   A published version of a journey.
      #
      #   @param created [Integer, nil] When the journey was created, in epoch milliseconds. It's the same on every vers
      #
      #   @param creator [String, nil]
      #
      #   @param name [String]
      #
      #   @param published [Integer, nil] When this version was published, in epoch milliseconds.
      #
      #   @param version [String] The version id, such as `v2`. Pass it to publish to roll back to this version.
    end
  end
end
