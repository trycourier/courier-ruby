# typed: strong

module Courier
  module Models
    class ElementalTextContent < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalTextContent, Courier::Internal::AnyHash)
        end

      sig { returns(Courier::ElementalTextContent::Type::OrSymbol) }
      attr_accessor :type

      # Alternate text for an `img`.
      sig { returns(T.nilable(String)) }
      attr_reader :alt_text

      sig { params(alt_text: String).void }
      attr_writer :alt_text

      # CSS background color behind the run's text, such as `#FFF59D`. Use a hex,
      # `rgb()`, `hsl()`, or named color. Applies to email.
      sig { returns(T.nilable(String)) }
      attr_reader :background_color

      sig { params(background_color: String).void }
      attr_writer :background_color

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :bold

      sig { params(bold: T::Boolean).void }
      attr_writer :bold

      # CSS color of the run's text.
      sig { returns(T.nilable(String)) }
      attr_reader :color

      sig { params(color: String).void }
      attr_writer :color

      # The run's text. Required for `string` and `link`. Supports Handlebars. How a
      # variable resolves depends on the content's `scope`. Under `strict`, which every
      # notification template uses, write `{{data.name}}`, `{{profile.email}}`,
      # `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
      # `{{name}}` renders as an empty string. Under `default`, which inline
      # `message.content` and tenant templates use when `scope` is left out, `{{name}}`
      # reads the send's `data` and `{{data.name}}` renders as an empty string. Block
      # helpers such as `{{#if ...}}` and partials work under both.
      sig { returns(T.nilable(String)) }
      attr_reader :content

      sig { params(content: String).void }
      attr_writer :content

      # Turns off click tracking for a `link` or `img`.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :disable_tracking

      sig { params(disable_tracking: T::Boolean).void }
      attr_writer :disable_tracking

      # CSS font size of the run's text, such as `16px`.
      sig { returns(T.nilable(String)) }
      attr_reader :font_size

      sig { params(font_size: String).void }
      attr_writer :font_size

      # CSS background color behind the run's text.
      sig { returns(T.nilable(String)) }
      attr_reader :highlight

      sig { params(highlight: String).void }
      attr_writer :highlight

      # The URL a `link` (required) or an `img` opens. Supports Handlebars, resolved the
      # same way as `content`.
      sig { returns(T.nilable(String)) }
      attr_reader :href

      sig { params(href: String).void }
      attr_writer :href

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :italic

      sig { params(italic: T::Boolean).void }
      attr_writer :italic

      # The image URL. Required for `img`.
      sig { returns(T.nilable(String)) }
      attr_reader :src

      sig { params(src: String).void }
      attr_writer :src

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :strikethrough

      sig { params(strikethrough: T::Boolean).void }
      attr_writer :strikethrough

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :underline

      sig { params(underline: T::Boolean).void }
      attr_writer :underline

      # CSS width for an `img`, such as `50px`.
      sig { returns(T.nilable(String)) }
      attr_reader :width

      sig { params(width: String).void }
      attr_writer :width

      # One inline run of a text element: a `string` with `content`, a `link` with
      # `content` and `href`, or an `img` with `src`. Style fields apply to the run.
      sig do
        params(
          type: Courier::ElementalTextContent::Type::OrSymbol,
          alt_text: String,
          background_color: String,
          bold: T::Boolean,
          color: String,
          content: String,
          disable_tracking: T::Boolean,
          font_size: String,
          highlight: String,
          href: String,
          italic: T::Boolean,
          src: String,
          strikethrough: T::Boolean,
          underline: T::Boolean,
          width: String
        ).returns(T.attached_class)
      end
      def self.new(
        type:,
        # Alternate text for an `img`.
        alt_text: nil,
        # CSS background color behind the run's text, such as `#FFF59D`. Use a hex,
        # `rgb()`, `hsl()`, or named color. Applies to email.
        background_color: nil,
        bold: nil,
        # CSS color of the run's text.
        color: nil,
        # The run's text. Required for `string` and `link`. Supports Handlebars. How a
        # variable resolves depends on the content's `scope`. Under `strict`, which every
        # notification template uses, write `{{data.name}}`, `{{profile.email}}`,
        # `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
        # `{{name}}` renders as an empty string. Under `default`, which inline
        # `message.content` and tenant templates use when `scope` is left out, `{{name}}`
        # reads the send's `data` and `{{data.name}}` renders as an empty string. Block
        # helpers such as `{{#if ...}}` and partials work under both.
        content: nil,
        # Turns off click tracking for a `link` or `img`.
        disable_tracking: nil,
        # CSS font size of the run's text, such as `16px`.
        font_size: nil,
        # CSS background color behind the run's text.
        highlight: nil,
        # The URL a `link` (required) or an `img` opens. Supports Handlebars, resolved the
        # same way as `content`.
        href: nil,
        italic: nil,
        # The image URL. Required for `img`.
        src: nil,
        strikethrough: nil,
        underline: nil,
        # CSS width for an `img`, such as `50px`.
        width: nil
      )
      end

      sig do
        override.returns(
          {
            type: Courier::ElementalTextContent::Type::OrSymbol,
            alt_text: String,
            background_color: String,
            bold: T::Boolean,
            color: String,
            content: String,
            disable_tracking: T::Boolean,
            font_size: String,
            highlight: String,
            href: String,
            italic: T::Boolean,
            src: String,
            strikethrough: T::Boolean,
            underline: T::Boolean,
            width: String
          }
        )
      end
      def to_hash
      end

      module Type
        extend Courier::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Courier::ElementalTextContent::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STRING =
          T.let(:string, Courier::ElementalTextContent::Type::TaggedSymbol)
        LINK = T.let(:link, Courier::ElementalTextContent::Type::TaggedSymbol)
        IMG = T.let(:img, Courier::ElementalTextContent::Type::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Courier::ElementalTextContent::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
