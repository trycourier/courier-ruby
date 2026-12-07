# typed: strong

module Courier
  module Models
    class ElementalListNodeWithType < Courier::Models::ElementalListNode
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalListNodeWithType, Courier::Internal::AnyHash)
        end

      sig do
        returns(T.nilable(Courier::ElementalListNodeWithType::Type::OrSymbol))
      end
      attr_reader :type

      sig do
        params(type: Courier::ElementalListNodeWithType::Type::OrSymbol).void
      end
      attr_writer :type

      # Renders an ordered (numbered) or unordered (bulleted) list. Each child is a
      # `list-item`. Lists nest up to 5 levels deep.
      sig do
        params(
          type: Courier::ElementalListNodeWithType::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(type: nil)
      end

      sig do
        override.returns(
          { type: Courier::ElementalListNodeWithType::Type::OrSymbol }
        )
      end
      def to_hash
      end

      module Type
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Courier::ElementalListNodeWithType::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LIST =
          T.let(:list, Courier::ElementalListNodeWithType::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalListNodeWithType::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
