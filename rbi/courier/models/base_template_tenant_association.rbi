# typed: strong

module Courier
  module Models
    class BaseTemplateTenantAssociation < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Courier::BaseTemplateTenantAssociation,
            Courier::Internal::AnyHash
          )
        end

      # The template's id
      sig { returns(String) }
      attr_accessor :id

      # The timestamp at which the template was created
      sig { returns(String) }
      attr_accessor :created_at

      # The timestamp at which the template was published. Null when the template has
      # never been published.
      sig { returns(T.nilable(String)) }
      attr_accessor :published_at

      # The timestamp at which the template was last updated
      sig { returns(String) }
      attr_accessor :updated_at

      # The template's version. Listing or reading the tenant's templates returns "v0",
      # the published version. A template that has never been published returns its
      # draft version instead. Creating, replacing or publishing returns the version as
      # "v" followed by an ISO 8601 timestamp (e.g., "v2026-11-20T15:04:05.123Z").
      sig { returns(String) }
      attr_accessor :version

      sig do
        params(
          id: String,
          created_at: String,
          published_at: T.nilable(String),
          updated_at: String,
          version: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The template's id
        id:,
        # The timestamp at which the template was created
        created_at:,
        # The timestamp at which the template was published. Null when the template has
        # never been published.
        published_at:,
        # The timestamp at which the template was last updated
        updated_at:,
        # The template's version. Listing or reading the tenant's templates returns "v0",
        # the published version. A template that has never been published returns its
        # draft version instead. Creating, replacing or publishing returns the version as
        # "v" followed by an ISO 8601 timestamp (e.g., "v2026-11-20T15:04:05.123Z").
        version:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: String,
            published_at: T.nilable(String),
            updated_at: String,
            version: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
