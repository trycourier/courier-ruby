# frozen_string_literal: true

module Courier
  module Models
    class ElementalTextContent < Courier::Internal::Type::BaseModel
      # @!attribute type
      #
      #   @return [Symbol, Courier::Models::ElementalTextContent::Type]
      required :type, enum: -> { Courier::ElementalTextContent::Type }

      # @!attribute alt_text
      #   Alternate text for an `img`.
      #
      #   @return [String, nil]
      optional :alt_text, String

      # @!attribute background_color
      #   CSS background color behind the run's text, such as `#FFF59D`. Use a hex,
      #   `rgb()`, `hsl()`, or named color. Applies to email.
      #
      #   @return [String, nil]
      optional :background_color, String

      # @!attribute bold
      #
      #   @return [Boolean, nil]
      optional :bold, Courier::Internal::Type::Boolean

      # @!attribute color
      #   CSS color of the run's text.
      #
      #   @return [String, nil]
      optional :color, String

      # @!attribute content
      #   The run's text. Required for `string` and `link`. Supports Handlebars. How a
      #   variable resolves depends on the content's `scope`. Under `strict`, which every
      #   notification template uses, write `{{data.name}}`, `{{profile.email}}`,
      #   `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
      #   `{{name}}` renders as an empty string. Under `default`, which inline
      #   `message.content` and tenant templates use when `scope` is left out, `{{name}}`
      #   reads the send's `data` and `{{data.name}}` renders as an empty string. Block
      #   helpers such as `{{#if ...}}` and partials work under both.
      #
      #   @return [String, nil]
      optional :content, String

      # @!attribute disable_tracking
      #   Turns off click tracking for a `link` or `img`.
      #
      #   @return [Boolean, nil]
      optional :disable_tracking, Courier::Internal::Type::Boolean

      # @!attribute font_size
      #   CSS font size of the run's text, such as `16px`.
      #
      #   @return [String, nil]
      optional :font_size, String

      # @!attribute highlight
      #   CSS background color behind the run's text.
      #
      #   @return [String, nil]
      optional :highlight, String

      # @!attribute href
      #   The URL a `link` (required) or an `img` opens. Supports Handlebars, resolved the
      #   same way as `content`.
      #
      #   @return [String, nil]
      optional :href, String

      # @!attribute italic
      #
      #   @return [Boolean, nil]
      optional :italic, Courier::Internal::Type::Boolean

      # @!attribute src
      #   The image URL. Required for `img`.
      #
      #   @return [String, nil]
      optional :src, String

      # @!attribute strikethrough
      #
      #   @return [Boolean, nil]
      optional :strikethrough, Courier::Internal::Type::Boolean

      # @!attribute underline
      #
      #   @return [Boolean, nil]
      optional :underline, Courier::Internal::Type::Boolean

      # @!attribute width
      #   CSS width for an `img`, such as `50px`.
      #
      #   @return [String, nil]
      optional :width, String

      # @!method initialize(type:, alt_text: nil, background_color: nil, bold: nil, color: nil, content: nil, disable_tracking: nil, font_size: nil, highlight: nil, href: nil, italic: nil, src: nil, strikethrough: nil, underline: nil, width: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalTextContent} for more details.
      #
      #   One inline run of a text element: a `string` with `content`, a `link` with
      #   `content` and `href`, or an `img` with `src`. Style fields apply to the run.
      #
      #   @param type [Symbol, Courier::Models::ElementalTextContent::Type]
      #
      #   @param alt_text [String] Alternate text for an `img`.
      #
      #   @param background_color [String] CSS background color behind the run's text, such as `#FFF59D`. Use a hex, `rgb()
      #
      #   @param bold [Boolean]
      #
      #   @param color [String] CSS color of the run's text.
      #
      #   @param content [String] The run's text. Required for `string` and `link`. Supports Handlebars. How a var
      #
      #   @param disable_tracking [Boolean] Turns off click tracking for a `link` or `img`.
      #
      #   @param font_size [String] CSS font size of the run's text, such as `16px`.
      #
      #   @param highlight [String] CSS background color behind the run's text.
      #
      #   @param href [String] The URL a `link` (required) or an `img` opens. Supports Handlebars, resolved the
      #
      #   @param italic [Boolean]
      #
      #   @param src [String] The image URL. Required for `img`.
      #
      #   @param strikethrough [Boolean]
      #
      #   @param underline [Boolean]
      #
      #   @param width [String] CSS width for an `img`, such as `50px`.

      # @see Courier::Models::ElementalTextContent#type
      module Type
        extend Courier::Internal::Type::Enum

        STRING = :string
        LINK = :link
        IMG = :img

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
