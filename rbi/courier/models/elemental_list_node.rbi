# typed: strong

module Courier
  module Models
    class ElementalListNode < Courier::Models::ElementalBaseNode
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalListNode, Courier::Internal::AnyHash)
        end

      # The list's items.
      sig { returns(T::Array[Courier::ElementalListItemNode]) }
      attr_accessor :elements

      # Whether the list is numbered (`ordered`) or bulleted (`unordered`).
      sig { returns(Courier::ElementalListNode::ListType::OrSymbol) }
      attr_accessor :list_type

      # CSS px font size for the whole list, e.g. `16px`. Email only.
      sig { returns(T.nilable(String)) }
      attr_accessor :font_size

      # A link URL for the bullet image.
      sig { returns(T.nilable(String)) }
      attr_accessor :img_href

      # The URL of an image to use as the bullet.
      sig { returns(T.nilable(String)) }
      attr_accessor :img_src

      # CSS line height for the whole list, as a px value or a unitless multiplier, e.g.
      # `24px` or `1.5`. Email only.
      sig { returns(T.nilable(String)) }
      attr_accessor :line_height

      # Region specific content. See
      # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      # for more details.
      sig { returns(T.nilable(T::Hash[Symbol, Courier::LocaleItem])) }
      attr_accessor :locales

      # CSS padding for the list.
      sig { returns(T.nilable(String)) }
      attr_accessor :padding

      # Renders an ordered (numbered) or unordered (bulleted) list. Each child is a
      # `list-item`. Lists nest up to 5 levels deep.
      sig do
        params(
          elements: T::Array[Courier::ElementalListItemNode::OrHash],
          list_type: Courier::ElementalListNode::ListType::OrSymbol,
          font_size: T.nilable(String),
          img_href: T.nilable(String),
          img_src: T.nilable(String),
          line_height: T.nilable(String),
          locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem::OrHash]),
          padding: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The list's items.
        elements:,
        # Whether the list is numbered (`ordered`) or bulleted (`unordered`).
        list_type:,
        # CSS px font size for the whole list, e.g. `16px`. Email only.
        font_size: nil,
        # A link URL for the bullet image.
        img_href: nil,
        # The URL of an image to use as the bullet.
        img_src: nil,
        # CSS line height for the whole list, as a px value or a unitless multiplier, e.g.
        # `24px` or `1.5`. Email only.
        line_height: nil,
        # Region specific content. See
        # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
        # for more details.
        locales: nil,
        # CSS padding for the list.
        padding: nil
      )
      end

      sig do
        override.returns(
          {
            elements: T::Array[Courier::ElementalListItemNode],
            list_type: Courier::ElementalListNode::ListType::OrSymbol,
            font_size: T.nilable(String),
            img_href: T.nilable(String),
            img_src: T.nilable(String),
            line_height: T.nilable(String),
            locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem]),
            padding: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      # Whether the list is numbered (`ordered`) or bulleted (`unordered`).
      module ListType
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::ElementalListNode::ListType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORDERED =
          T.let(:ordered, Courier::ElementalListNode::ListType::TaggedSymbol)
        UNORDERED =
          T.let(:unordered, Courier::ElementalListNode::ListType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalListNode::ListType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
