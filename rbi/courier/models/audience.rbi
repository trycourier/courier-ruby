# typed: strong

module Courier
  module Models
    class Audience < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Courier::Audience, Courier::Internal::AnyHash) }

      # A unique identifier representing the audience_id
      sig { returns(String) }
      attr_accessor :id

      sig { returns(String) }
      attr_accessor :created_at

      # A description of the audience
      sig { returns(String) }
      attr_accessor :description

      # The name of the audience
      sig { returns(String) }
      attr_accessor :name

      sig { returns(String) }
      attr_accessor :updated_at

      # The audience's filter: a group of rules (`operator` and `filters`), or a single
      # condition (`operator`, `path` and `value`).
      sig { returns(T.nilable(Courier::AudienceFilterConfig)) }
      attr_reader :filter

      sig do
        params(filter: T.nilable(Courier::AudienceFilterConfig::OrHash)).void
      end
      attr_writer :filter

      # The logical operator (AND/OR) combining the top-level `filter.filters`.
      # Convenience alias for `filter.operator`.
      sig { returns(T.nilable(Courier::Audience::Operator::TaggedSymbol)) }
      attr_reader :operator

      sig { params(operator: Courier::Audience::Operator::OrSymbol).void }
      attr_writer :operator

      sig do
        params(
          id: String,
          created_at: String,
          description: String,
          name: String,
          updated_at: String,
          filter: T.nilable(Courier::AudienceFilterConfig::OrHash),
          operator: Courier::Audience::Operator::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # A unique identifier representing the audience_id
        id:,
        created_at:,
        # A description of the audience
        description:,
        # The name of the audience
        name:,
        updated_at:,
        # The audience's filter: a group of rules (`operator` and `filters`), or a single
        # condition (`operator`, `path` and `value`).
        filter: nil,
        # The logical operator (AND/OR) combining the top-level `filter.filters`.
        # Convenience alias for `filter.operator`.
        operator: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: String,
            description: String,
            name: String,
            updated_at: String,
            filter: T.nilable(Courier::AudienceFilterConfig),
            operator: Courier::Audience::Operator::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      # The logical operator (AND/OR) combining the top-level `filter.filters`.
      # Convenience alias for `filter.operator`.
      module Operator
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::Audience::Operator) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AND = T.let(:AND, Courier::Audience::Operator::TaggedSymbol)
        OR = T.let(:OR, Courier::Audience::Operator::TaggedSymbol)

        sig do
          override.returns(T::Array[Courier::Audience::Operator::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
