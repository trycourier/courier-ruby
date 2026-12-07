# typed: strong

module Courier
  module Models
    class ElementalMetaNode < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::ElementalMetaNode, Courier::Internal::AnyHash)
        end

      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :channels

      sig { returns(T.nilable(String)) }
      attr_accessor :loop_

      sig { returns(T.nilable(String)) }
      attr_accessor :ref

      # The title to be displayed by supported channels. For example, the email subject.
      # Supports Handlebars, which is how to make it conditional.
      sig { returns(T.nilable(String)) }
      attr_accessor :title

      # The meta element contains information describing the notification that may be
      # used by a particular channel or provider. One important field is the title field
      # which will be used as the title for channels that support it. Unlike other
      # elements, meta does not support `if`. For a conditional subject, use Handlebars
      # in `title`, for example `{{#if data.isUrgent}}Urgent{{else}}Update{{/if}}`.
      sig do
        params(
          channels: T.nilable(T::Array[String]),
          loop_: T.nilable(String),
          ref: T.nilable(String),
          title: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        channels: nil,
        loop_: nil,
        ref: nil,
        # The title to be displayed by supported channels. For example, the email subject.
        # Supports Handlebars, which is how to make it conditional.
        title: nil
      )
      end

      sig do
        override.returns(
          {
            channels: T.nilable(T::Array[String]),
            loop_: T.nilable(String),
            ref: T.nilable(String),
            title: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
