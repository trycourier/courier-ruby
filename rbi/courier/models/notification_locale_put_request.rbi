# typed: strong

module Courier
  module Models
    class NotificationLocalePutRequest < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Courier::NotificationLocalePutRequest,
            Courier::Internal::AnyHash
          )
        end

      # Elements with locale-specific content overrides.
      sig { returns(T::Array[Courier::NotificationLocalePutRequest::Element]) }
      attr_accessor :elements

      # Template state. Defaults to `DRAFT`.
      sig { returns(T.nilable(Courier::NotificationTemplateState::OrSymbol)) }
      attr_reader :state

      sig { params(state: Courier::NotificationTemplateState::OrSymbol).void }
      attr_writer :state

      # Request body for setting locale-specific content overrides. Each element
      # override must include the target element ID.
      sig do
        params(
          elements:
            T::Array[Courier::NotificationLocalePutRequest::Element::OrHash],
          state: Courier::NotificationTemplateState::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # Elements with locale-specific content overrides.
        elements:,
        # Template state. Defaults to `DRAFT`.
        state: nil
      )
      end

      sig do
        override.returns(
          {
            elements: T::Array[Courier::NotificationLocalePutRequest::Element],
            state: Courier::NotificationTemplateState::OrSymbol
          }
        )
      end
      def to_hash
      end

      class Element < Courier::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Courier::NotificationLocalePutRequest::Element,
              Courier::Internal::AnyHash
            )
          end

        # Target element ID.
        sig { returns(String) }
        attr_accessor :id

        # Localized text.
        sig { returns(T.nilable(String)) }
        attr_reader :content

        sig { params(content: String).void }
        attr_writer :content

        # Localized child elements.
        sig { returns(T.nilable(T::Array[T::Hash[Symbol, T.anything]])) }
        attr_reader :elements

        sig { params(elements: T::Array[T::Hash[Symbol, T.anything]]).void }
        attr_writer :elements

        # Localized link.
        sig { returns(T.nilable(String)) }
        attr_reader :href

        sig { params(href: String).void }
        attr_writer :href

        # Localized raw channel content.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :raw

        sig { params(raw: T::Hash[Symbol, T.anything]).void }
        attr_writer :raw

        # Localized image source.
        sig { returns(T.nilable(String)) }
        attr_reader :src

        sig { params(src: String).void }
        attr_writer :src

        # Localized title, for a meta element.
        sig { returns(T.nilable(String)) }
        attr_reader :title

        sig { params(title: String).void }
        attr_writer :title

        # One element's translated fields. Send the element's `id` and only the fields its
        # type localizes, never `type` or other structural fields, which the default
        # content already sets. A text element localizes `content` and `elements`. An
        # action localizes `content` and `href`. An image localizes `href` and `src`. A
        # meta element localizes `title`. A channel localizes `elements` and `raw`. Quote
        # and html elements localize `content`. Columns, column and list elements localize
        # `elements`. A list item localizes `content` and `elements`. Group, divider,
        # jsonnet, partial and comment elements can't be localized.
        sig do
          params(
            id: String,
            content: String,
            elements: T::Array[T::Hash[Symbol, T.anything]],
            href: String,
            raw: T::Hash[Symbol, T.anything],
            src: String,
            title: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Target element ID.
          id:,
          # Localized text.
          content: nil,
          # Localized child elements.
          elements: nil,
          # Localized link.
          href: nil,
          # Localized raw channel content.
          raw: nil,
          # Localized image source.
          src: nil,
          # Localized title, for a meta element.
          title: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              content: String,
              elements: T::Array[T::Hash[Symbol, T.anything]],
              href: String,
              raw: T::Hash[Symbol, T.anything],
              src: String,
              title: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
