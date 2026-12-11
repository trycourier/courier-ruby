# typed: strong

module Courier
  module Models
    class ElementalHTMLNode < Courier::Models::ElementalBaseNode
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalHTMLNode, Courier::Internal::AnyHash)
        end

      # Raw HTML string to render inside the notification. Supports Handlebars. How a
      # variable resolves depends on the content's `scope`. Under `strict`, which every
      # notification template uses, write `{{data.name}}`, `{{profile.email}}`,
      # `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
      # `{{name}}` renders as an empty string. Under `default`, which inline
      # `message.content` and tenant templates use when `scope` is left out, `{{name}}`
      # reads the send's `data` and `{{data.name}}` renders as an empty string. Block
      # helpers such as `{{#if ...}}` and partials work under both.
      sig { returns(String) }
      attr_accessor :content

      # Region specific content. See
      # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      # for more details.
      sig { returns(T.nilable(T::Hash[Symbol, Courier::LocaleItem])) }
      attr_accessor :locales

      # Raw HTML string inside an Elemental document. When rendering a message, this
      # node is turned into output only for the email channel; for other channels it
      # produces no blocks.
      sig do
        params(
          content: String,
          locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem::OrHash])
        ).returns(T.attached_class)
      end
      def self.new(
        # Raw HTML string to render inside the notification. Supports Handlebars. How a
        # variable resolves depends on the content's `scope`. Under `strict`, which every
        # notification template uses, write `{{data.name}}`, `{{profile.email}}`,
        # `{{tenant.name}}`, or `{{$.item.name}}` inside a `loop`, because a bare
        # `{{name}}` renders as an empty string. Under `default`, which inline
        # `message.content` and tenant templates use when `scope` is left out, `{{name}}`
        # reads the send's `data` and `{{data.name}}` renders as an empty string. Block
        # helpers such as `{{#if ...}}` and partials work under both.
        content:,
        # Region specific content. See
        # [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
        # for more details.
        locales: nil
      )
      end

      sig do
        override.returns(
          {
            content: String,
            locales: T.nilable(T::Hash[Symbol, Courier::LocaleItem])
          }
        )
      end
      def to_hash
      end
    end
  end
end
