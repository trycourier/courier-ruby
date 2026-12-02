# frozen_string_literal: true

module Courier
  module Models
    class NotificationLocalePutRequest < Courier::Internal::Type::BaseModel
      # @!attribute elements
      #   Elements with locale-specific content overrides.
      #
      #   @return [Array<Courier::Models::NotificationLocalePutRequest::Element>]
      required :elements,
               -> { Courier::Internal::Type::ArrayOf[Courier::NotificationLocalePutRequest::Element] }

      # @!attribute state
      #   Template state. Defaults to `DRAFT`.
      #
      #   @return [Symbol, Courier::Models::NotificationTemplateState, nil]
      optional :state, enum: -> { Courier::NotificationTemplateState }

      # @!method initialize(elements:, state: nil)
      #   Request body for setting locale-specific content overrides. Each element
      #   override must include the target element ID.
      #
      #   @param elements [Array<Courier::Models::NotificationLocalePutRequest::Element>] Elements with locale-specific content overrides.
      #
      #   @param state [Symbol, Courier::Models::NotificationTemplateState] Template state. Defaults to `DRAFT`.

      class Element < Courier::Internal::Type::BaseModel
        # @!attribute id
        #   Target element ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute content
        #   Localized text.
        #
        #   @return [String, nil]
        optional :content, String

        # @!attribute elements
        #   Localized child elements.
        #
        #   @return [Array<Hash{Symbol=>Object}>, nil]
        optional :elements,
                 Courier::Internal::Type::ArrayOf[Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]]

        # @!attribute href
        #   Localized link.
        #
        #   @return [String, nil]
        optional :href, String

        # @!attribute raw
        #   Localized raw channel content.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :raw, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]

        # @!attribute src
        #   Localized image source.
        #
        #   @return [String, nil]
        optional :src, String

        # @!attribute title
        #   Localized title, for a meta element.
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(id:, content: nil, elements: nil, href: nil, raw: nil, src: nil, title: nil)
        #   One element's translated fields. Send the element's `id` and only the fields its
        #   type localizes, never `type` or other structural fields, which the default
        #   content already sets. A text element localizes `content` and `elements`. An
        #   action localizes `content` and `href`. An image localizes `href` and `src`. A
        #   meta element localizes `title`. A channel localizes `elements` and `raw`. Quote
        #   and html elements localize `content`. Columns, column and list elements localize
        #   `elements`. A list item localizes `content` and `elements`. Group, divider,
        #   jsonnet, partial and comment elements can't be localized.
        #
        #   @param id [String] Target element ID.
        #
        #   @param content [String] Localized text.
        #
        #   @param elements [Array<Hash{Symbol=>Object}>] Localized child elements.
        #
        #   @param href [String] Localized link.
        #
        #   @param raw [Hash{Symbol=>Object}] Localized raw channel content.
        #
        #   @param src [String] Localized image source.
        #
        #   @param title [String] Localized title, for a meta element.
      end
    end
  end
end
