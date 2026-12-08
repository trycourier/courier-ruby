# typed: strong

module Courier
  module Models
    class SendMessageParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Courier::SendMessageParams, Courier::Internal::AnyHash)
        end

      # The message property has the following primary top-level properties. They define
      # the destination and content of the message.
      sig { returns(Courier::SendMessageParams::Message) }
      attr_reader :message

      sig { params(message: Courier::SendMessageParams::Message::OrHash).void }
      attr_writer :message

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig { returns(T.nilable(String)) }
      attr_reader :x_idempotency_expiration

      sig { params(x_idempotency_expiration: String).void }
      attr_writer :x_idempotency_expiration

      sig do
        params(
          message: Courier::SendMessageParams::Message::OrHash,
          idempotency_key: String,
          x_idempotency_expiration: String,
          request_options: Courier::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The message property has the following primary top-level properties. They define
        # the destination and content of the message.
        message:,
        idempotency_key: nil,
        x_idempotency_expiration: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            message: Courier::SendMessageParams::Message,
            idempotency_key: String,
            x_idempotency_expiration: String,
            request_options: Courier::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Message < Courier::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Courier::SendMessageParams::Message,
              Courier::Internal::AnyHash
            )
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :brand_id

        # Define run-time configuration for channels. Valid ChannelId's: email, sms, push,
        # inbox, direct_message, banner, webhook.
        sig { returns(T.nilable(T::Hash[Symbol, Courier::Channel])) }
        attr_accessor :channels

        # Describes content that will work for email, inbox, push, chat, or any channel
        # id.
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

        sig { returns(T.nilable(Courier::MessageContext)) }
        attr_reader :context

        sig { params(context: T.nilable(Courier::MessageContext::OrHash)).void }
        attr_writer :context

        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :data

        sig { returns(T.nilable(Courier::SendMessageParams::Message::Delay)) }
        attr_reader :delay

        sig do
          params(
            delay: T.nilable(Courier::SendMessageParams::Message::Delay::OrHash)
          ).void
        end
        attr_writer :delay

        sig { returns(T.nilable(Courier::SendMessageParams::Message::Expiry)) }
        attr_reader :expiry

        sig do
          params(
            expiry:
              T.nilable(Courier::SendMessageParams::Message::Expiry::OrHash)
          ).void
        end
        attr_writer :expiry

        sig do
          returns(T.nilable(Courier::SendMessageParams::Message::Metadata))
        end
        attr_reader :metadata

        sig do
          params(
            metadata:
              T.nilable(Courier::SendMessageParams::Message::Metadata::OrHash)
          ).void
        end
        attr_writer :metadata

        sig do
          returns(T.nilable(Courier::SendMessageParams::Message::Preferences))
        end
        attr_reader :preferences

        sig do
          params(
            preferences:
              T.nilable(
                Courier::SendMessageParams::Message::Preferences::OrHash
              )
          ).void
        end
        attr_writer :preferences

        sig do
          returns(T.nilable(T::Hash[Symbol, Courier::MessageProvidersType]))
        end
        attr_accessor :providers

        # Customize which channels/providers Courier may deliver the message through.
        sig { returns(T.nilable(Courier::SendMessageParams::Message::Routing)) }
        attr_reader :routing

        sig do
          params(
            routing:
              T.nilable(Courier::SendMessageParams::Message::Routing::OrHash)
          ).void
        end
        attr_writer :routing

        # The template to send: a workspace template's id or alias. To send a tenant's own
        # version of a template, use `tenant/<template_id>` (the word `tenant` is literal)
        # and set the tenant in `context.tenant_id`.
        sig { returns(T.nilable(String)) }
        attr_accessor :template

        sig { returns(T.nilable(Courier::SendMessageParams::Message::Timeout)) }
        attr_reader :timeout

        sig do
          params(
            timeout:
              T.nilable(Courier::SendMessageParams::Message::Timeout::OrHash)
          ).void
        end
        attr_writer :timeout

        # The recipient or a list of recipients of the message
        sig do
          returns(
            T.nilable(
              T.any(
                Courier::UserRecipient,
                Courier::AudienceRecipient,
                Courier::ListRecipient,
                Courier::ListPatternRecipient,
                Courier::SlackRecipient,
                Courier::MsTeamsRecipient,
                Courier::PagerdutyRecipient,
                Courier::WebhookRecipient,
                T::Array[
                  T.any(
                    Courier::UserRecipient,
                    Courier::AudienceRecipient,
                    Courier::ListRecipient,
                    Courier::ListPatternRecipient,
                    Courier::SlackRecipient,
                    Courier::MsTeamsRecipient,
                    Courier::PagerdutyRecipient,
                    Courier::WebhookRecipient
                  )
                ]
              )
            )
          )
        end
        attr_accessor :to

        # The message property has the following primary top-level properties. They define
        # the destination and content of the message.
        sig do
          params(
            brand_id: T.nilable(String),
            channels: T.nilable(T::Hash[Symbol, Courier::Channel::OrHash]),
            content:
              T.any(
                Courier::ElementalContentSugar::OrHash,
                Courier::ElementalContent::OrHash
              ),
            context: T.nilable(Courier::MessageContext::OrHash),
            data: T.nilable(T::Hash[Symbol, T.anything]),
            delay:
              T.nilable(Courier::SendMessageParams::Message::Delay::OrHash),
            expiry:
              T.nilable(Courier::SendMessageParams::Message::Expiry::OrHash),
            metadata:
              T.nilable(Courier::SendMessageParams::Message::Metadata::OrHash),
            preferences:
              T.nilable(
                Courier::SendMessageParams::Message::Preferences::OrHash
              ),
            providers:
              T.nilable(T::Hash[Symbol, Courier::MessageProvidersType::OrHash]),
            routing:
              T.nilable(Courier::SendMessageParams::Message::Routing::OrHash),
            template: T.nilable(String),
            timeout:
              T.nilable(Courier::SendMessageParams::Message::Timeout::OrHash),
            to:
              T.nilable(
                T.any(
                  Courier::UserRecipient::OrHash,
                  Courier::AudienceRecipient::OrHash,
                  Courier::ListRecipient::OrHash,
                  Courier::ListPatternRecipient::OrHash,
                  Courier::SlackRecipient::OrHash,
                  Courier::MsTeamsRecipient::OrHash,
                  Courier::PagerdutyRecipient::OrHash,
                  Courier::WebhookRecipient::OrHash,
                  T::Array[
                    T.any(
                      Courier::UserRecipient::OrHash,
                      Courier::AudienceRecipient::OrHash,
                      Courier::ListRecipient::OrHash,
                      Courier::ListPatternRecipient::OrHash,
                      Courier::SlackRecipient::OrHash,
                      Courier::MsTeamsRecipient::OrHash,
                      Courier::PagerdutyRecipient::OrHash,
                      Courier::WebhookRecipient::OrHash
                    )
                  ]
                )
              )
          ).returns(T.attached_class)
        end
        def self.new(
          brand_id: nil,
          # Define run-time configuration for channels. Valid ChannelId's: email, sms, push,
          # inbox, direct_message, banner, webhook.
          channels: nil,
          # Describes content that will work for email, inbox, push, chat, or any channel
          # id.
          content: nil,
          context: nil,
          data: nil,
          delay: nil,
          expiry: nil,
          metadata: nil,
          preferences: nil,
          providers: nil,
          # Customize which channels/providers Courier may deliver the message through.
          routing: nil,
          # The template to send: a workspace template's id or alias. To send a tenant's own
          # version of a template, use `tenant/<template_id>` (the word `tenant` is literal)
          # and set the tenant in `context.tenant_id`.
          template: nil,
          timeout: nil,
          # The recipient or a list of recipients of the message
          to: nil
        )
        end

        sig do
          override.returns(
            {
              brand_id: T.nilable(String),
              channels: T.nilable(T::Hash[Symbol, Courier::Channel]),
              content:
                T.any(
                  Courier::ElementalContentSugar,
                  Courier::ElementalContent
                ),
              context: T.nilable(Courier::MessageContext),
              data: T.nilable(T::Hash[Symbol, T.anything]),
              delay: T.nilable(Courier::SendMessageParams::Message::Delay),
              expiry: T.nilable(Courier::SendMessageParams::Message::Expiry),
              metadata:
                T.nilable(Courier::SendMessageParams::Message::Metadata),
              preferences:
                T.nilable(Courier::SendMessageParams::Message::Preferences),
              providers:
                T.nilable(T::Hash[Symbol, Courier::MessageProvidersType]),
              routing: T.nilable(Courier::SendMessageParams::Message::Routing),
              template: T.nilable(String),
              timeout: T.nilable(Courier::SendMessageParams::Message::Timeout),
              to:
                T.nilable(
                  T.any(
                    Courier::UserRecipient,
                    Courier::AudienceRecipient,
                    Courier::ListRecipient,
                    Courier::ListPatternRecipient,
                    Courier::SlackRecipient,
                    Courier::MsTeamsRecipient,
                    Courier::PagerdutyRecipient,
                    Courier::WebhookRecipient,
                    T::Array[
                      T.any(
                        Courier::UserRecipient,
                        Courier::AudienceRecipient,
                        Courier::ListRecipient,
                        Courier::ListPatternRecipient,
                        Courier::SlackRecipient,
                        Courier::MsTeamsRecipient,
                        Courier::PagerdutyRecipient,
                        Courier::WebhookRecipient
                      )
                    ]
                  )
                )
            }
          )
        end
        def to_hash
        end

        # Describes content that will work for email, inbox, push, chat, or any channel
        # id.
        module Content
          extend Courier::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(Courier::ElementalContentSugar, Courier::ElementalContent)
            end

          sig do
            override.returns(
              T::Array[Courier::SendMessageParams::Message::Content::Variants]
            )
          end
          def self.variants
          end
        end

        class Delay < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Delay,
                Courier::Internal::AnyHash
              )
            end

          # The duration of the delay in milliseconds.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :duration

          # IANA timezone identifier (e.g., "America/Los_Angeles", "UTC"). Used when
          # resolving opening hours expressions. Takes precedence over user profile timezone
          # settings.
          sig { returns(T.nilable(String)) }
          attr_accessor :timezone

          # ISO 8601 timestamp or opening_hours-like format.
          sig { returns(T.nilable(String)) }
          attr_accessor :until_

          sig do
            params(
              duration: T.nilable(Integer),
              timezone: T.nilable(String),
              until_: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The duration of the delay in milliseconds.
            duration: nil,
            # IANA timezone identifier (e.g., "America/Los_Angeles", "UTC"). Used when
            # resolving opening hours expressions. Takes precedence over user profile timezone
            # settings.
            timezone: nil,
            # ISO 8601 timestamp or opening_hours-like format.
            until_: nil
          )
          end

          sig do
            override.returns(
              {
                duration: T.nilable(Integer),
                timezone: T.nilable(String),
                until_: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        class Expiry < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Expiry,
                Courier::Internal::AnyHash
              )
            end

          # Duration in ms or ISO8601 duration (e.g. P1DT4H).
          sig do
            returns(
              Courier::SendMessageParams::Message::Expiry::ExpiresIn::Variants
            )
          end
          attr_accessor :expires_in

          # Epoch or ISO8601 timestamp with timezone.
          sig { returns(T.nilable(String)) }
          attr_accessor :expires_at

          sig do
            params(
              expires_in:
                Courier::SendMessageParams::Message::Expiry::ExpiresIn::Variants,
              expires_at: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Duration in ms or ISO8601 duration (e.g. P1DT4H).
            expires_in:,
            # Epoch or ISO8601 timestamp with timezone.
            expires_at: nil
          )
          end

          sig do
            override.returns(
              {
                expires_in:
                  Courier::SendMessageParams::Message::Expiry::ExpiresIn::Variants,
                expires_at: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # Duration in ms or ISO8601 duration (e.g. P1DT4H).
          module ExpiresIn
            extend Courier::Internal::Type::Union

            Variants = T.type_alias { T.any(String, Integer) }

            sig do
              override.returns(
                T::Array[
                  Courier::SendMessageParams::Message::Expiry::ExpiresIn::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end

        class Metadata < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Metadata,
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

        class Preferences < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Preferences,
                Courier::Internal::AnyHash
              )
            end

          # The subscription topic to apply to the message.
          sig { returns(String) }
          attr_accessor :subscription_topic_id

          sig do
            params(subscription_topic_id: String).returns(T.attached_class)
          end
          def self.new(
            # The subscription topic to apply to the message.
            subscription_topic_id:
          )
          end

          sig { override.returns({ subscription_topic_id: String }) }
          def to_hash
          end
        end

        class Routing < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Routing,
                Courier::Internal::AnyHash
              )
            end

          # A list of channels or providers (or nested routing rules).
          sig { returns(T::Array[T.any(String, Courier::MessageRouting)]) }
          attr_accessor :channels

          sig do
            returns(
              Courier::SendMessageParams::Message::Routing::Method::OrSymbol
            )
          end
          attr_accessor :method_

          # Customize which channels/providers Courier may deliver the message through.
          sig do
            params(
              channels: T::Array[T.any(String, Courier::MessageRouting)],
              method_:
                Courier::SendMessageParams::Message::Routing::Method::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # A list of channels or providers (or nested routing rules).
            channels:,
            method_:
          )
          end

          sig do
            override.returns(
              {
                channels: T::Array[T.any(String, Courier::MessageRouting)],
                method_:
                  Courier::SendMessageParams::Message::Routing::Method::OrSymbol
              }
            )
          end
          def to_hash
          end

          module Method
            extend Courier::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Courier::SendMessageParams::Message::Routing::Method
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALL =
              T.let(
                :all,
                Courier::SendMessageParams::Message::Routing::Method::TaggedSymbol
              )
            SINGLE =
              T.let(
                :single,
                Courier::SendMessageParams::Message::Routing::Method::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Courier::SendMessageParams::Message::Routing::Method::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Timeout < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::SendMessageParams::Message::Timeout,
                Courier::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(T::Hash[Symbol, Integer])) }
          attr_accessor :channel

          sig do
            returns(
              T.nilable(
                Courier::SendMessageParams::Message::Timeout::Criteria::OrSymbol
              )
            )
          end
          attr_accessor :criteria

          sig { returns(T.nilable(Integer)) }
          attr_accessor :escalation

          sig { returns(T.nilable(Integer)) }
          attr_accessor :message

          sig { returns(T.nilable(T::Hash[Symbol, Integer])) }
          attr_accessor :provider

          sig do
            params(
              channel: T.nilable(T::Hash[Symbol, Integer]),
              criteria:
                T.nilable(
                  Courier::SendMessageParams::Message::Timeout::Criteria::OrSymbol
                ),
              escalation: T.nilable(Integer),
              message: T.nilable(Integer),
              provider: T.nilable(T::Hash[Symbol, Integer])
            ).returns(T.attached_class)
          end
          def self.new(
            channel: nil,
            criteria: nil,
            escalation: nil,
            message: nil,
            provider: nil
          )
          end

          sig do
            override.returns(
              {
                channel: T.nilable(T::Hash[Symbol, Integer]),
                criteria:
                  T.nilable(
                    Courier::SendMessageParams::Message::Timeout::Criteria::OrSymbol
                  ),
                escalation: T.nilable(Integer),
                message: T.nilable(Integer),
                provider: T.nilable(T::Hash[Symbol, Integer])
              }
            )
          end
          def to_hash
          end

          module Criteria
            extend Courier::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Courier::SendMessageParams::Message::Timeout::Criteria
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NO_ESCALATION =
              T.let(
                :"no-escalation",
                Courier::SendMessageParams::Message::Timeout::Criteria::TaggedSymbol
              )
            DELIVERED =
              T.let(
                :delivered,
                Courier::SendMessageParams::Message::Timeout::Criteria::TaggedSymbol
              )
            VIEWED =
              T.let(
                :viewed,
                Courier::SendMessageParams::Message::Timeout::Criteria::TaggedSymbol
              )
            ENGAGED =
              T.let(
                :engaged,
                Courier::SendMessageParams::Message::Timeout::Criteria::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Courier::SendMessageParams::Message::Timeout::Criteria::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # The recipient or a list of recipients of the message
        module To
          extend Courier::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Courier::UserRecipient,
                Courier::AudienceRecipient,
                Courier::ListRecipient,
                Courier::ListPatternRecipient,
                Courier::SlackRecipient,
                Courier::MsTeamsRecipient,
                Courier::PagerdutyRecipient,
                Courier::WebhookRecipient,
                T::Array[
                  Courier::SendMessageParams::Message::To::UnionMember8::Variants
                ]
              )
            end

          # A single recipient of the message. Choose one of the following types based on
          # how you want to identify the recipient: - **User**: Send to a specific user by
          # user_id, email, or phone number - **Audience**: Send to all users in an
          # audience - **List**: Send to all users in a list - **List Pattern**: Send to
          # users in lists matching a pattern - **Slack**: Send via Slack (channel, email,
          # or user_id) - **MS Teams**: Send via Microsoft Teams - **PagerDuty**: Send via
          # PagerDuty - **Webhook**: Send via webhook
          module UnionMember8
            extend Courier::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Courier::UserRecipient,
                  Courier::AudienceRecipient,
                  Courier::ListRecipient,
                  Courier::ListPatternRecipient,
                  Courier::SlackRecipient,
                  Courier::MsTeamsRecipient,
                  Courier::PagerdutyRecipient,
                  Courier::WebhookRecipient
                )
              end

            sig do
              override.returns(
                T::Array[
                  Courier::SendMessageParams::Message::To::UnionMember8::Variants
                ]
              )
            end
            def self.variants
            end
          end

          sig do
            override.returns(
              T::Array[Courier::SendMessageParams::Message::To::Variants]
            )
          end
          def self.variants
          end

          UnionMember8Array =
            T.let(
              Courier::Internal::Type::ArrayOf[
                union: Courier::SendMessageParams::Message::To::UnionMember8
              ],
              Courier::Internal::Type::Converter
            )
        end
      end
    end
  end
end
