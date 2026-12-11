# frozen_string_literal: true

module Courier
  module Models
    class ElementalTextNode < Courier::Models::ElementalBaseNode
      # @!attribute align
      #   Text alignment.
      #
      #   @return [Symbol, Courier::Models::ElementalTextNode::Align, nil]
      optional :align, enum: -> { Courier::ElementalTextNode::Align }

      # @!attribute background_color
      #   A background color for the text block. Any valid CSS color value.
      #
      #   @return [String, nil]
      optional :background_color, String, nil?: true

      # @!attribute border_color
      #   A border color for the text block. Any valid CSS color value.
      #
      #   @return [String, nil]
      optional :border_color, String, nil?: true

      # @!attribute border_size
      #   The border width for the text block, e.g. `1px`.
      #
      #   @return [String, nil]
      optional :border_size, String, nil?: true

      # @!attribute content
      #   The text content displayed in the notification. Either this field must be
      #   specified, or the elements field. Supports Handlebars. How a variable resolves
      #   depends on the content's `scope`. Under `strict`, which every notification
      #   template uses, write `{{data.name}}`, `{{profile.email}}`, `{{tenant.name}}`, or
      #   `{{$.item.name}}` inside a `loop`, because a bare `{{name}}` renders as an empty
      #   string. Under `default`, which inline `message.content` and tenant templates use
      #   when `scope` is left out, `{{name}}` reads the send's `data` and `{{data.name}}`
      #   renders as an empty string. Block helpers such as `{{#if ...}}` and partials
      #   work under both.
      #
      #   @return [String, nil]
      optional :content, String

      # @!attribute elements
      #   The text as inline runs (string, link and img), each with its own styling. Set
      #   this, `content`, or both. When both are set, Courier uses `elements` and ignores
      #   `content`.
      #
      #   @return [Array<Courier::Models::ElementalTextContent>, nil]
      optional :elements, -> { Courier::Internal::Type::ArrayOf[Courier::ElementalTextContent] }, nil?: true

      # @!attribute font_size
      #   CSS px font size for this text block, e.g. `16px`. Overrides the size of the
      #   `text_style` preset. Email only.
      #
      #   @return [String, nil]
      optional :font_size, String, nil?: true

      # @!attribute format_
      #
      #   @return [Symbol, Courier::Models::ElementalTextNode::Format, nil]
      optional :format_, enum: -> { Courier::ElementalTextNode::Format }, api_name: :format, nil?: true

      # @!attribute line_height
      #   CSS line height for this text block, as a px value or a unitless multiplier,
      #   e.g. `24px` or `1.5`. Email only.
      #
      #   @return [String, nil]
      optional :line_height, String, nil?: true

      # @!attribute locales
      #   Region specific content. See
      #   [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      #   for more details.
      #
      #   @return [Hash{Symbol=>Courier::Models::LocaleItem}, nil]
      optional :locales, -> { Courier::Internal::Type::HashOf[Courier::LocaleItem] }, nil?: true

      # @!attribute padding
      #   CSS padding for the text block, e.g. `8px 16px`.
      #
      #   @return [String, nil]
      optional :padding, String, nil?: true

      # @!attribute text_style
      #   Allows the text to be rendered as a heading level.
      #
      #   @return [Symbol, Courier::Models::TextStyle, nil]
      optional :text_style, enum: -> { Courier::TextStyle }, nil?: true

      # @!method initialize(align: nil, background_color: nil, border_color: nil, border_size: nil, content: nil, elements: nil, font_size: nil, format_: nil, line_height: nil, locales: nil, padding: nil, text_style: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalTextNode} for more details.
      #
      #   Represents a body of text to be rendered inside of the notification.
      #
      #   @param align [Symbol, Courier::Models::ElementalTextNode::Align] Text alignment.
      #
      #   @param background_color [String, nil] A background color for the text block. Any valid CSS color value.
      #
      #   @param border_color [String, nil] A border color for the text block. Any valid CSS color value.
      #
      #   @param border_size [String, nil] The border width for the text block, e.g. `1px`.
      #
      #   @param content [String] The text content displayed in the notification. Either this field must be specif
      #
      #   @param elements [Array<Courier::Models::ElementalTextContent>, nil] The text as inline runs (string, link and img), each with its own styling. Set t
      #
      #   @param font_size [String, nil] CSS px font size for this text block, e.g. `16px`. Overrides the size of the `te
      #
      #   @param format_ [Symbol, Courier::Models::ElementalTextNode::Format, nil]
      #
      #   @param line_height [String, nil] CSS line height for this text block, as a px value or a unitless multiplier, e.g
      #
      #   @param locales [Hash{Symbol=>Courier::Models::LocaleItem}, nil] Region specific content. See [locales docs](https://www.courier.com/docs/platfor
      #
      #   @param padding [String, nil] CSS padding for the text block, e.g. `8px 16px`.
      #
      #   @param text_style [Symbol, Courier::Models::TextStyle, nil] Allows the text to be rendered as a heading level.

      # Text alignment.
      module Align
        extend Courier::Internal::Type::Enum

        LEFT = :left
        CENTER = :center
        RIGHT = :right
        FULL = :full

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module Format
        extend Courier::Internal::Type::Enum

        MARKDOWN = :markdown

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
