# frozen_string_literal: true

module Courier
  module Models
    class LocaleItem < Courier::Internal::Type::BaseModel
      # @!attribute content
      #
      #   @return [String, nil]
      optional :content, String, nil?: true

      # @!attribute elements
      #   The elements to render for this locale instead of the element's own.
      #
      #   @return [Array<Hash{Symbol=>Object}>, nil]
      optional :elements,
               Courier::Internal::Type::ArrayOf[Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]],
               nil?: true

      # @!attribute href
      #
      #   @return [String, nil]
      optional :href, String, nil?: true

      # @!attribute raw
      #   Raw provider content for this locale instead of the channel's own.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :raw, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

      # @!attribute src
      #
      #   @return [String, nil]
      optional :src, String, nil?: true

      # @!attribute title
      #
      #   @return [String, nil]
      optional :title, String, nil?: true

      # @!method initialize(content: nil, elements: nil, href: nil, raw: nil, src: nil, title: nil)
      #   One element's content for one locale. Set the fields of the element being
      #   localized: `content` for text, quote and html, `title` for meta, `href` and
      #   `src` for action and image, and `elements` or `raw` for channel, list and
      #   list-item. Handlebars in these overrides resolves the same way as in the
      #   underlying field, following the content's `scope`.
      #
      #   @param content [String, nil]
      #
      #   @param elements [Array<Hash{Symbol=>Object}>, nil] The elements to render for this locale instead of the element's own.
      #
      #   @param href [String, nil]
      #
      #   @param raw [Hash{Symbol=>Object}, nil] Raw provider content for this locale instead of the channel's own.
      #
      #   @param src [String, nil]
      #
      #   @param title [String, nil]
    end

    # @type [Courier::Internal::Type::Converter]
    Locales = Courier::Internal::Type::HashOf[-> { Courier::LocaleItem }]
  end
end
