# frozen_string_literal: true

module Courier
  module Models
    class PostTenantTemplatePublishRequest < Courier::Internal::Type::BaseModel
      # @!attribute version
      #   The version of the template to publish: "latest", or a version string, which is
      #   "v" followed by an ISO 8601 timestamp (e.g., "v2026-11-20T15:04:05.123Z"). If
      #   not provided, defaults to "latest".
      #
      #   @return [String, nil]
      optional :version, String

      # @!method initialize(version: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::PostTenantTemplatePublishRequest} for more details.
      #
      #   Request body for publishing a tenant template version
      #
      #   @param version [String] The version of the template to publish: "latest", or a version string, which is
    end
  end
end
