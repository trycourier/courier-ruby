# typed: strong

module Courier
  module Models
    class InboundBulkMessage < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::InboundBulkMessage, Courier::Internal::AnyHash)
        end

      # An event ID mapped to a template (for example `welcome-email`), or a template
      # ID. Ignored when `message` is set.
      sig { returns(String) }
      attr_accessor :event

      sig { returns(T.nilable(String)) }
      attr_accessor :brand

      # Ignored. To send Elemental content, put it in `message.content` instead of
      # setting `event`.
      sig do
        returns(
          T.nilable(
            T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
          )
        )
      end
      attr_accessor :content

      sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
      attr_accessor :data

      sig { returns(T.nilable(T::Hash[Symbol, T::Hash[Symbol, T.anything]])) }
      attr_accessor :locale

      # A send-style message to send to each user's `to`. When set, the job sends this
      # and ignores `event`.
      sig { returns(T.nilable(Courier::InboundBulkMessage::Message)) }
      attr_reader :message

      sig { params(message: Courier::InboundBulkMessage::Message::OrHash).void }
      attr_writer :message

      sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
      attr_accessor :override

      # Ignored. To send a template, put it in `message.template` instead of setting
      # `event`.
      sig { returns(T.nilable(String)) }
      attr_accessor :template

      # The message every user in the job gets. By default the job sends the template
      # that `event` maps to, to each user's `recipient`. Set `message` instead to send
      # a send-style message (a `template` or `content`) to each user's `to`. `event` is
      # still required then, but ignored.
      sig do
        params(
          event: String,
          brand: T.nilable(String),
          content:
            T.nilable(
              T.any(
                Courier::ElementalContentSugar::OrHash,
                Courier::ElementalContent::OrHash
              )
            ),
          data: T.nilable(T::Hash[Symbol, T.anything]),
          locale: T.nilable(T::Hash[Symbol, T::Hash[Symbol, T.anything]]),
          message: Courier::InboundBulkMessage::Message::OrHash,
          override: T.nilable(T::Hash[Symbol, T.anything]),
          template: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # An event ID mapped to a template (for example `welcome-email`), or a template
        # ID. Ignored when `message` is set.
        event:,
        brand: nil,
        # Ignored. To send Elemental content, put it in `message.content` instead of
        # setting `event`.
        content: nil,
        data: nil,
        locale: nil,
        # A send-style message to send to each user's `to`. When set, the job sends this
        # and ignores `event`.
        message: nil,
        override: nil,
        # Ignored. To send a template, put it in `message.template` instead of setting
        # `event`.
        template: nil
      )
      end

      sig do
        override.returns(
          {
            event: String,
            brand: T.nilable(String),
            content:
              T.nilable(
                T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
              ),
            data: T.nilable(T::Hash[Symbol, T.anything]),
            locale: T.nilable(T::Hash[Symbol, T::Hash[Symbol, T.anything]]),
            message: Courier::InboundBulkMessage::Message,
            override: T.nilable(T::Hash[Symbol, T.anything]),
            template: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      # Ignored. To send Elemental content, put it in `message.content` instead of
      # setting `event`.
      module Content
        extend Courier::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
          end

        sig do
          override.returns(
            T::Array[Courier::InboundBulkMessage::Content::Variants]
          )
        end
        def self.variants
        end
      end

      class Message < Courier::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Courier::InboundBulkMessage::Message,
              Courier::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(String)) }
        attr_reader :brand_id

        sig { params(brand_id: String).void }
        attr_writer :brand_id

        sig { returns(T.nilable(T::Hash[Symbol, Courier::Channel])) }
        attr_reader :channels

        sig { params(channels: T::Hash[Symbol, Courier::Channel::OrHash]).void }
        attr_writer :channels

        # Elemental content to send instead of a template.
        sig do
          returns(
            T.nilable(
              T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
            )
          )
        end
        attr_reader :content

        sig do
          params(
            content:
              T.any(
                Courier::ElementalContentSugar::OrHash,
                Courier::ElementalContent::OrHash
              )
          ).void
        end
        attr_writer :content

        # Data for every user, merged with each user's own `data`.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :data

        sig { params(data: T::Hash[Symbol, T.anything]).void }
        attr_writer :data

        sig do
          returns(T.nilable(Courier::InboundBulkMessage::Message::Metadata))
        end
        attr_reader :metadata

        sig do
          params(
            metadata: Courier::InboundBulkMessage::Message::Metadata::OrHash
          ).void
        end
        attr_writer :metadata

        sig do
          returns(T.nilable(T::Hash[Symbol, Courier::MessageProvidersType]))
        end
        attr_reader :providers

        sig do
          params(
            providers: T::Hash[Symbol, Courier::MessageProvidersType::OrHash]
          ).void
        end
        attr_writer :providers

        sig { returns(T.nilable(Courier::MessageRouting)) }
        attr_reader :routing

        sig { params(routing: Courier::MessageRouting::OrHash).void }
        attr_writer :routing

        # Template ID or alias to send.
        sig { returns(T.nilable(String)) }
        attr_reader :template

        sig { params(template: String).void }
        attr_writer :template

        # A send-style message to send to each user's `to`. When set, the job sends this
        # and ignores `event`.
        sig do
          params(
            brand_id: String,
            channels: T::Hash[Symbol, Courier::Channel::OrHash],
            content:
              T.any(
                Courier::ElementalContentSugar::OrHash,
                Courier::ElementalContent::OrHash
              ),
            data: T::Hash[Symbol, T.anything],
            metadata: Courier::InboundBulkMessage::Message::Metadata::OrHash,
            providers: T::Hash[Symbol, Courier::MessageProvidersType::OrHash],
            routing: Courier::MessageRouting::OrHash,
            template: String
          ).returns(T.attached_class)
        end
        def self.new(
          brand_id: nil,
          channels: nil,
          # Elemental content to send instead of a template.
          content: nil,
          # Data for every user, merged with each user's own `data`.
          data: nil,
          metadata: nil,
          providers: nil,
          routing: nil,
          # Template ID or alias to send.
          template: nil
        )
        end

        sig do
          override.returns(
            {
              brand_id: String,
              channels: T::Hash[Symbol, Courier::Channel],
              content:
                T.any(
                  Courier::ElementalContentSugar,
                  Courier::ElementalContent
                ),
              data: T::Hash[Symbol, T.anything],
              metadata: Courier::InboundBulkMessage::Message::Metadata,
              providers: T::Hash[Symbol, Courier::MessageProvidersType],
              routing: Courier::MessageRouting,
              template: String
            }
          )
        end
        def to_hash
        end

        # Elemental content to send instead of a template.
        module Content
          extend Courier::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
            end

          sig do
            override.returns(
              T::Array[Courier::InboundBulkMessage::Message::Content::Variants]
            )
          end
          def self.variants
          end
        end

        class Metadata < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::InboundBulkMessage::Message::Metadata,
                Courier::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(String)) }
          attr_accessor :event

          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :tags

          sig { returns(T.nilable(String)) }
          attr_accessor :trace_id

          sig { returns(T.nilable(Courier::Utm)) }
          attr_reader :utm

          sig { params(utm: T.nilable(Courier::Utm::OrHash)).void }
          attr_writer :utm

          sig do
            params(
              event: T.nilable(String),
              tags: T.nilable(T::Array[String]),
              trace_id: T.nilable(String),
              utm: T.nilable(Courier::Utm::OrHash)
            ).returns(T.attached_class)
          end
          def self.new(event: nil, tags: nil, trace_id: nil, utm: nil)
          end

          sig do
            override.returns(
              {
                event: T.nilable(String),
                tags: T.nilable(T::Array[String]),
                trace_id: T.nilable(String),
                utm: T.nilable(Courier::Utm)
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
