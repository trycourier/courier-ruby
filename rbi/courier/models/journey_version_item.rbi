# typed: strong

module Courier
  module Models
    class JourneyVersionItem < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::JourneyVersionItem, Courier::Internal::AnyHash)
        end

      # When the journey was created, in epoch milliseconds. It's the same on every
      # version, so use `published` for when this version went live.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :created

      sig { returns(T.nilable(String)) }
      attr_accessor :creator

      sig { returns(String) }
      attr_accessor :name

      # When this version was published, in epoch milliseconds.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :published

      # The version id, such as `v2`. Pass it to publish to roll back to this version.
      sig { returns(String) }
      attr_accessor :version

      # A published version of a journey.
      sig do
        params(
          created: T.nilable(Integer),
          creator: T.nilable(String),
          name: String,
          published: T.nilable(Integer),
          version: String
        ).returns(T.attached_class)
      end
      def self.new(
        # When the journey was created, in epoch milliseconds. It's the same on every
        # version, so use `published` for when this version went live.
        created:,
        creator:,
        name:,
        # When this version was published, in epoch milliseconds.
        published:,
        # The version id, such as `v2`. Pass it to publish to roll back to this version.
        version:
      )
      end

      sig do
        override.returns(
          {
            created: T.nilable(Integer),
            creator: T.nilable(String),
            name: String,
            published: T.nilable(Integer),
            version: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
