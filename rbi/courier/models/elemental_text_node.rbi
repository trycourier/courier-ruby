# typed: strong

module Courier
  module Models
    class ElementalTextNode < Courier::Models::ElementalBaseNode
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalTextNode, Courier::Internal::AnyHash)
        end

      # Text alignment.
      sig { returns(T.nilable(Courier::ElementalTextNode::Align::OrSymbol)) }
      attr_reader :align

      sig { params(align: Courier::ElementalTextNode::Align::OrSymbol).void }
      attr_writer :align

      # A background color for the text block. Any valid CSS color value.
      sig { returns(T.nilable(String)) }
      attr_accessor :background_color

      # A border color for the text block. Any valid CSS color value.
      sig { returns(T.nilable(String)) }
      attr_accessor :border_color

      # The border width for the text block, e.g. `1px`.
      sig { returns(T.nilable(String)) }
      attr_accessor :border_size

      # The text content displayed in the notification. Either this field must be
      # specified, or the elements field. Supports Handlebars. How a variable resolves
      # depends on the content's `scope`. Under `strict`, which every notification
      # template uses, write `{{data.name}}`, `{{profile.email}}`, `{{tenant.name}}`, or
      # `{{$.item.name}}` inside a `loop`, because a bare `{{name}}` renders as an empty
      # string. Under `default`, which inline `message.content` and tenant templates use
      # when `scope` is left out, `{{name}}` reads the send's `data` and `{{data.name}}`
      # renders as an empty string. Block helpers such as `{{#if ...}}` and partials
      # work under both.
      sig { returns(T.nilable(String)) }
      attr_reader :content

      sig { params(content: String).void }
      attr_writer :content

      # The text as inline runs (string, link and img), each with its own styling. Set
      # this, `content`, or both. When both are set, Courier uses `elements` and ignores
      # `content`.
      sig { returns(T.nilable(T::Array[Courier::ElementalTextContent])) }
      attr_accessor :elements

      # CSS px font size for this text block, e.g. `16px`. Overrides the size of the
      # `text_style` preset. Email only.
      sig { returns(T.nilable(String)) }
      attr_accessor :font_size

      sig { returns(T.nilable(Courier::ElementalTextNode::Format::OrSymbol)) }
      attr_accessor :format_

      # CSS line height for this text block, as a px value or a unitless multiplier,
      # e.g. `24px` or `1.5`. Email only.
      sig { returns(T.nilable(String)) }
      attr_accessor :line_height

      # Region specific content. See
      # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      # for more details.
      sig { returns(T.nilable(T::Hash[Symbol, Courier::LocaleItem])) }
      attr_accessor :locales

      # CSS padding for the text block, e.g. `8px 16px`.
      sig { returns(T.nilable(String)) }
      attr_accessor :padding

      # Allows the text to be rendered as a heading level.
      sig { returns(T.nilable(Courier::TextStyle::OrSymbol)) }
      attr_accessor :text_style

      # Represents a body of text to be rendered inside of the notification.
      sig do
        params(
          align: Courier::ElementalTextNode::Align::OrSymbol,
          background_color: T.nilable(String),
          border_color: T.nilable(String),
          border_size: T.nilable(String),
          content: String,
          elements: T.nilable(T::Array[Courier::ElementalTextContent::OrHash]),
          font_size: T.nilable(String),
          format_: T.nilable(Courier::ElementalTextNode::Format::OrSymbol),
          line_height: T.nilable(String),
          locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem::OrHash]),
          padding: T.nilable(String),
          text_style: T.nilable(Courier::TextStyle::OrSymbol)
        ).returns(T.attached_class)
      end
      def self.new(
        # Text alignment.
        align: nil,
        # A background color for the text block. Any valid CSS color value.
        background_color: nil,
        # A border color for the text block. Any valid CSS color value.
        border_color: nil,
        # The border width for the text block, e.g. `1px`.
        border_size: nil,
        # The text content displayed in the notification. Either this field must be
        # specified, or the elements field. Supports Handlebars. How a variable resolves
        # depends on the content's `scope`. Under `strict`, which every notification
        # template uses, write `{{data.name}}`, `{{profile.email}}`, `{{tenant.name}}`, or
        # `{{$.item.name}}` inside a `loop`, because a bare `{{name}}` renders as an empty
        # string. Under `default`, which inline `message.content` and tenant templates use
        # when `scope` is left out, `{{name}}` reads the send's `data` and `{{data.name}}`
        # renders as an empty string. Block helpers such as `{{#if ...}}` and partials
        # work under both.
        content: nil,
        # The text as inline runs (string, link and img), each with its own styling. Set
        # this, `content`, or both. When both are set, Courier uses `elements` and ignores
        # `content`.
        elements: nil,
        # CSS px font size for this text block, e.g. `16px`. Overrides the size of the
        # `text_style` preset. Email only.
        font_size: nil,
        format_: nil,
        # CSS line height for this text block, as a px value or a unitless multiplier,
        # e.g. `24px` or `1.5`. Email only.
        line_height: nil,
        # Region specific content. See
        # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
        # for more details.
        locales: nil,
        # CSS padding for the text block, e.g. `8px 16px`.
        padding: nil,
        # Allows the text to be rendered as a heading level.
        text_style: nil
      )
      end

      sig do
        override.returns(
          {
            align: Courier::ElementalTextNode::Align::OrSymbol,
            background_color: T.nilable(String),
            border_color: T.nilable(String),
            border_size: T.nilable(String),
            content: String,
            elements: T.nilable(T::Array[Courier::ElementalTextContent]),
            font_size: T.nilable(String),
            format_: T.nilable(Courier::ElementalTextNode::Format::OrSymbol),
            line_height: T.nilable(String),
            locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem]),
            padding: T.nilable(String),
            text_style: T.nilable(Courier::TextStyle::OrSymbol)
          }
        )
      end
      def to_hash
      end

      # Text alignment.
      module Align
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::ElementalTextNode::Align) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LEFT = T.let(:left, Courier::ElementalTextNode::Align::TaggedSymbol)
        CENTER = T.let(:center, Courier::ElementalTextNode::Align::TaggedSymbol)
        RIGHT = T.let(:right, Courier::ElementalTextNode::Align::TaggedSymbol)
        FULL = T.let(:full, Courier::ElementalTextNode::Align::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalTextNode::Align::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      module Format
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::ElementalTextNode::Format) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MARKDOWN =
          T.let(:markdown, Courier::ElementalTextNode::Format::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalTextNode::Format::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
