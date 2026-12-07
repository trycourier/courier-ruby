# frozen_string_literal: true

module Courier
  module Models
    class BaseTemplateTenantAssociation < Courier::Internal::Type::BaseModel
      # @!attribute id
      #   The template's id
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #   The timestamp at which the template was created
      #
      #   @return [String]
      required :created_at, String

      # @!attribute published_at
      #   The timestamp at which the template was published. Null when the template has
      #   never been published.
      #
      #   @return [String, nil]
      required :published_at, String, nil?: true

      # @!attribute updated_at
      #   The timestamp at which the template was last updated
      #
      #   @return [String]
      required :updated_at, String

      # @!attribute version
      #   The template's version. Listing or reading the tenant's templates returns "v0",
      #   the published version. A template that has never been published returns its
      #   draft version instead. Creating, replacing or publishing returns the version as
      #   "v" followed by an ISO 8601 timestamp (e.g., "v2026-11-20T15:04:05.123Z").
      #
      #   @return [String]
      required :version, String

      # @!method initialize(id:, created_at:, published_at:, updated_at:, version:)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::BaseTemplateTenantAssociation} for more details.
      #
      #   @param id [String] The template's id
      #
      #   @param created_at [String] The timestamp at which the template was created
      #
      #   @param published_at [String, nil] The timestamp at which the template was published. Null when the template has ne
      #
      #   @param updated_at [String] The timestamp at which the template was last updated
      #
      #   @param version [String] The template's version. Listing or reading the tenant's templates returns "v0",
    end
  end
end
