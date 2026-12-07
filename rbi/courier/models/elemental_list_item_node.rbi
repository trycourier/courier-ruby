# typed: strong

module Courier
  module Models
    class ElementalListItemNode < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalListItemNode, Courier::Internal::AnyHash)
        end

      # The item's content: inline runs (`string`, `link` or `img`, as in a text
      # element's `elements`), and optionally a nested `list`.
      sig { returns(T::Array[T::Hash[Symbol, T.anything]]) }
      attr_accessor :elements

      sig { returns(Courier::ElementalListItemNode::Type::OrSymbol) }
      attr_accessor :type

      sig { returns(T.nilable(String)) }
      attr_accessor :id

      sig { returns(T.nilable(String)) }
      attr_accessor :background_color

      sig { returns(T.nilable(String)) }
      attr_accessor :border_color

      sig { returns(T.nilable(String)) }
      attr_accessor :border_size

      # A condition that decides whether the item renders.
      sig { returns(T.nilable(String)) }
      attr_accessor :if_

      # Region specific content. See
      # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      # for more details.
      sig { returns(T.nilable(T::Hash[Symbol, Courier::LocaleItem])) }
      attr_accessor :locales

      # A data path to repeat the item for each entry of.
      sig { returns(T.nilable(String)) }
      attr_accessor :loop_

      sig { returns(T.nilable(String)) }
      attr_accessor :padding

      # One item of a list.
      sig do
        params(
          elements: T::Array[T::Hash[Symbol, T.anything]],
          type: Courier::ElementalListItemNode::Type::OrSymbol,
          id: T.nilable(String),
          background_color: T.nilable(String),
          border_color: T.nilable(String),
          border_size: T.nilable(String),
          if_: T.nilable(String),
          locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem::OrHash]),
          loop_: T.nilable(String),
          padding: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The item's content: inline runs (`string`, `link` or `img`, as in a text
        # element's `elements`), and optionally a nested `list`.
        elements:,
        type:,
        id: nil,
        background_color: nil,
        border_color: nil,
        border_size: nil,
        # A condition that decides whether the item renders.
        if_: nil,
        # Region specific content. See
        # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
        # for more details.
        locales: nil,
        # A data path to repeat the item for each entry of.
        loop_: nil,
        padding: nil
      )
      end

      sig do
        override.returns(
          {
            elements: T::Array[T::Hash[Symbol, T.anything]],
            type: Courier::ElementalListItemNode::Type::OrSymbol,
            id: T.nilable(String),
            background_color: T.nilable(String),
            border_color: T.nilable(String),
            border_size: T.nilable(String),
            if_: T.nilable(String),
            locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem]),
            loop_: T.nilable(String),
            padding: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      module Type
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::ElementalListItemNode::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LIST_ITEM =
          T.let(
            :"list-item",
            Courier::ElementalListItemNode::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Courier::ElementalListItemNode::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
