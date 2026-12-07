# typed: strong

module Courier
  module Models
    class AudienceUpdateParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Courier::AudienceUpdateParams, Courier::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :audience_id

      # A description of the audience
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # The audience's filter: a group of rules (`operator` and `filters`), or a single
      # condition (`operator`, `path` and `value`).
      sig { returns(T.nilable(Courier::AudienceFilterConfig)) }
      attr_reader :filter

      sig do
        params(filter: T.nilable(Courier::AudienceFilterConfig::OrHash)).void
      end
      attr_writer :filter

      # The name of the audience
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # The logical operator (AND/OR) combining the top-level `filter.filters`.
      # Convenience alias for `filter.operator`: if set, it is applied to the top-level
      # filter group. Prefer setting `operator` directly inside `filter`.
      sig do
        returns(T.nilable(Courier::AudienceUpdateParams::Operator::OrSymbol))
      end
      attr_accessor :operator

      sig do
        params(
          audience_id: String,
          description: T.nilable(String),
          filter: T.nilable(Courier::AudienceFilterConfig::OrHash),
          name: T.nilable(String),
          operator:
            T.nilable(Courier::AudienceUpdateParams::Operator::OrSymbol),
          request_options: Courier::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        audience_id:,
        # A description of the audience
        description: nil,
        # The audience's filter: a group of rules (`operator` and `filters`), or a single
        # condition (`operator`, `path` and `value`).
        filter: nil,
        # The name of the audience
        name: nil,
        # The logical operator (AND/OR) combining the top-level `filter.filters`.
        # Convenience alias for `filter.operator`: if set, it is applied to the top-level
        # filter group. Prefer setting `operator` directly inside `filter`.
        operator: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            audience_id: String,
            description: T.nilable(String),
            filter: T.nilable(Courier::AudienceFilterConfig),
            name: T.nilable(String),
            operator:
              T.nilable(Courier::AudienceUpdateParams::Operator::OrSymbol),
            request_options: Courier::RequestOptions
          }
        )
      end
      def to_hash
      end

      # The logical operator (AND/OR) combining the top-level `filter.filters`.
      # Convenience alias for `filter.operator`: if set, it is applied to the top-level
      # filter group. Prefer setting `operator` directly inside `filter`.
      module Operator
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Courier::AudienceUpdateParams::Operator)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AND = T.let(:AND, Courier::AudienceUpdateParams::Operator::TaggedSymbol)
        OR = T.let(:OR, Courier::AudienceUpdateParams::Operator::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::AudienceUpdateParams::Operator::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
