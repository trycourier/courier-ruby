# frozen_string_literal: true

module Courier
  module Models
    class ElementalListItemNode < Courier::Internal::Type::BaseModel
      # @!attribute elements
      #   The item's content: inline runs (`string`, `link` or `img`, as in a text
      #   element's `elements`), and optionally a nested `list`.
      #
      #   @return [Array<Hash{Symbol=>Object}>]
      required :elements,
               Courier::Internal::Type::ArrayOf[Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]]

      # @!attribute type
      #
      #   @return [Symbol, Courier::Models::ElementalListItemNode::Type]
      required :type, enum: -> { Courier::ElementalListItemNode::Type }

      # @!attribute id
      #
      #   @return [String, nil]
      optional :id, String, nil?: true

      # @!attribute background_color
      #
      #   @return [String, nil]
      optional :background_color, String, nil?: true

      # @!attribute border_color
      #
      #   @return [String, nil]
      optional :border_color, String, nil?: true

      # @!attribute border_size
      #
      #   @return [String, nil]
      optional :border_size, String, nil?: true

      # @!attribute if_
      #   A condition that decides whether the item renders.
      #
      #   @return [String, nil]
      optional :if_, String, api_name: :if, nil?: true

      # @!attribute locales
      #   Region specific content. See
      #   [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      #   for more details.
      #
      #   @return [Hash{Symbol=>Courier::Models::LocaleItem}, nil]
      optional :locales, -> { Courier::Internal::Type::HashOf[Courier::LocaleItem] }, nil?: true

      # @!attribute loop_
      #   A data path to repeat the item for each entry of.
      #
      #   @return [String, nil]
      optional :loop_, String, api_name: :loop, nil?: true

      # @!attribute padding
      #
      #   @return [String, nil]
      optional :padding, String, nil?: true

      # @!method initialize(elements:, type:, id: nil, background_color: nil, border_color: nil, border_size: nil, if_: nil, locales: nil, loop_: nil, padding: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalListItemNode} for more details.
      #
      #   One item of a list.
      #
      #   @param elements [Array<Hash{Symbol=>Object}>] The item's content: inline runs (`string`, `link` or `img`, as in a text element
      #
      #   @param type [Symbol, Courier::Models::ElementalListItemNode::Type]
      #
      #   @param id [String, nil]
      #
      #   @param background_color [String, nil]
      #
      #   @param border_color [String, nil]
      #
      #   @param border_size [String, nil]
      #
      #   @param if_ [String, nil] A condition that decides whether the item renders.
      #
      #   @param locales [Hash{Symbol=>Courier::Models::LocaleItem}, nil] Region specific content. See [locales docs](https://www.courier.com/docs/platfor
      #
      #   @param loop_ [String, nil] A data path to repeat the item for each entry of.
      #
      #   @param padding [String, nil]

      # @see Courier::Models::ElementalListItemNode#type
      module Type
        extend Courier::Internal::Type::Enum

        LIST_ITEM = :"list-item"

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
