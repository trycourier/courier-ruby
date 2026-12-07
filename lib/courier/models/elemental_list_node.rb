# frozen_string_literal: true

module Courier
  module Models
    class ElementalListNode < Courier::Models::ElementalBaseNode
      # @!attribute elements
      #   The list's items.
      #
      #   @return [Array<Courier::Models::ElementalListItemNode>]
      required :elements, -> { Courier::Internal::Type::ArrayOf[Courier::ElementalListItemNode] }

      # @!attribute list_type
      #   Whether the list is numbered (`ordered`) or bulleted (`unordered`).
      #
      #   @return [Symbol, Courier::Models::ElementalListNode::ListType]
      required :list_type, enum: -> { Courier::ElementalListNode::ListType }

      # @!attribute font_size
      #   CSS px font size for the whole list, e.g. `16px`. Email only.
      #
      #   @return [String, nil]
      optional :font_size, String, nil?: true

      # @!attribute img_href
      #   A link URL for the bullet image.
      #
      #   @return [String, nil]
      optional :img_href, String, api_name: :imgHref, nil?: true

      # @!attribute img_src
      #   The URL of an image to use as the bullet.
      #
      #   @return [String, nil]
      optional :img_src, String, api_name: :imgSrc, nil?: true

      # @!attribute line_height
      #   CSS line height for the whole list, as a px value or a unitless multiplier, e.g.
      #   `24px` or `1.5`. Email only.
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
      #   CSS padding for the list.
      #
      #   @return [String, nil]
      optional :padding, String, nil?: true

      # @!method initialize(elements:, list_type:, font_size: nil, img_href: nil, img_src: nil, line_height: nil, locales: nil, padding: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalListNode} for more details.
      #
      #   Renders an ordered (numbered) or unordered (bulleted) list. Each child is a
      #   `list-item`. Lists nest up to 5 levels deep.
      #
      #   @param elements [Array<Courier::Models::ElementalListItemNode>] The list's items.
      #
      #   @param list_type [Symbol, Courier::Models::ElementalListNode::ListType] Whether the list is numbered (`ordered`) or bulleted (`unordered`).
      #
      #   @param font_size [String, nil] CSS px font size for the whole list, e.g. `16px`. Email only.
      #
      #   @param img_href [String, nil] A link URL for the bullet image.
      #
      #   @param img_src [String, nil] The URL of an image to use as the bullet.
      #
      #   @param line_height [String, nil] CSS line height for the whole list, as a px value or a unitless multiplier, e.g.
      #
      #   @param locales [Hash{Symbol=>Courier::Models::LocaleItem}, nil] Region specific content. See [locales docs](https://www.courier.com/docs/platfor
      #
      #   @param padding [String, nil] CSS padding for the list.

      # Whether the list is numbered (`ordered`) or bulleted (`unordered`).
      module ListType
        extend Courier::Internal::Type::Enum

        ORDERED = :ordered
        UNORDERED = :unordered

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
