# typed: strong

module Courier
  module Models
    class ElementalHTMLNodeWithType < Courier::Models::ElementalHTMLNode
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalHTMLNodeWithType, Courier::Internal::AnyHash)
        end

      sig { returns(Courier::ElementalHTMLNodeWithType::Type::OrSymbol) }
      attr_accessor :type

      # Raw HTML string inside an Elemental document. When rendering a message, this
      # node is turned into output only for the email channel; for other channels it
      # produces no blocks.
      sig do
        params(
          type: Courier::ElementalHTMLNodeWithType::Type::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(type:)
      end

      sig do
        override.returns(
          { type: Courier::ElementalHTMLNodeWithType::Type::OrSymbol }
        )
      end
      def to_hash
      end

      module Type
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Courier::ElementalHTMLNodeWithType::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        HTML =
          T.let(:html, Courier::ElementalHTMLNodeWithType::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalHTMLNodeWithType::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
