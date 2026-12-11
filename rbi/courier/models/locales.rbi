# typed: strong

module Courier
  module Models
    class LocaleItem < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Courier::LocaleItem, Courier::Internal::AnyHash) }

      sig { returns(T.nilable(String)) }
      attr_accessor :content

      # The elements to render for this locale instead of the element's own.
      sig { returns(T.nilable(T::Array[T::Hash[Symbol, T.anything]])) }
      attr_accessor :elements

      sig { returns(T.nilable(String)) }
      attr_accessor :href

      # Raw provider content for this locale instead of the channel's own.
      sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
      attr_accessor :raw

      sig { returns(T.nilable(String)) }
      attr_accessor :src

      sig { returns(T.nilable(String)) }
      attr_accessor :title

      # One element's content for one locale. Set the fields of the element being
      # localized: `content` for text, quote and html, `title` for meta, `href` and
      # `src` for action and image, and `elements` or `raw` for channel, list and
      # list-item. Handlebars in these overrides resolves the same way as in the
      # underlying field, following the content's `scope`.
      sig do
        params(
          content: T.nilable(String),
          elements: T.nilable(T::Array[T::Hash[Symbol, T.anything]]),
          href: T.nilable(String),
          raw: T.nilable(T::Hash[Symbol, T.anything]),
          src: T.nilable(String),
          title: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        content: nil,
        # The elements to render for this locale instead of the element's own.
        elements: nil,
        href: nil,
        # Raw provider content for this locale instead of the channel's own.
        raw: nil,
        src: nil,
        title: nil
      )
      end

      sig do
        override.returns(
          {
            content: T.nilable(String),
            elements: T.nilable(T::Array[T::Hash[Symbol, T.anything]]),
            href: T.nilable(String),
            raw: T.nilable(T::Hash[Symbol, T.anything]),
            src: T.nilable(String),
            title: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end

    Locales =
      T.let(
        Courier::Internal::Type::HashOf[Courier::LocaleItem],
        Courier::Internal::Type::Converter
      )
  end
end
