# typed: strong

module Courier
  module Models
    class ElementalDividerNodeWithType < Courier::Models::ElementalDividerNode
      OrHash =
        T.type_alias do
          T.any(
            Courier::ElementalDividerNodeWithType,
            Courier::Internal::AnyHash
          )
        end

      sig { returns(Courier::ElementalDividerNodeWithType::Type::OrSymbol) }
      attr_accessor :type

      # Renders a dividing line between elements.
      sig do
        params(
          type: Courier::ElementalDividerNodeWithType::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(type:)
      end

      sig do
        override.returns(
          { type: Courier::ElementalDividerNodeWithType::Type::OrSymbol }
        )
      end
      def to_hash
      end

      module Type
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Courier::ElementalDividerNodeWithType::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DIVIDER =
          T.let(
            :divider,
            Courier::ElementalDividerNodeWithType::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Courier::ElementalDividerNodeWithType::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
