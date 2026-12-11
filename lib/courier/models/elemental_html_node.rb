# frozen_string_literal: true

module Courier
  module Models
    class ElementalHTMLNode < Courier::Models::ElementalBaseNode
      # @!attribute content
      #   Raw HTML string to render inside the notification. Supports Handlebars. How a
      #   variable resolves depends on the content's `scope`. Under `strict`, which every
      #   notification template uses, write `{{data.name}}`, `{{profile.email}}`,
      #   `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
      #   `{{name}}` renders as an empty string. Under `default`, which inline
      #   `message.content` and tenant templates use when `scope` is left out, `{{name}}`
      #   reads the send's `data` and `{{data.name}}` renders as an empty string. Block
      #   helpers such as `{{#if ...}}` and partials work under both.
      #
      #   @return [String]
      required :content, String

      # @!attribute locales
      #   Region specific content. See
      #   [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      #   for more details.
      #
      #   @return [Hash{Symbol=>Courier::Models::LocaleItem}, nil]
      optional :locales, -> { Courier::Internal::Type::HashOf[Courier::LocaleItem] }, nil?: true

      # @!method initialize(content:, locales: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalHTMLNode} for more details.
      #
      #   Raw HTML string inside an Elemental document. When rendering a message, this
      #   node is turned into output only for the email channel; for other channels it
      #   produces no blocks.
      #
      #   @param content [String] Raw HTML string to render inside the notification. Supports Handlebars. How a va
      #
      #   @param locales [Hash{Symbol=>Courier::Models::LocaleItem}, nil] Region specific content. See [locales docs](https://www.courier.com/docs/platfor
    end
  end
end
