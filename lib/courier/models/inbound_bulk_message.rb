# frozen_string_literal: true

module Courier
  module Models
    class InboundBulkMessage < Courier::Internal::Type::BaseModel
      # @!attribute event
      #   An event ID mapped to a template (for example `welcome-email`), or a template
      #   ID. Ignored when `message` is set.
      #
      #   @return [String]
      required :event, String

      # @!attribute brand
      #
      #   @return [String, nil]
      optional :brand, String, nil?: true

      # @!attribute content
      #   @deprecated
      #
      #   Ignored. To send Elemental content, put it in `message.content` instead of
      #   setting `event`.
      #
      #   @return [Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent, nil]
      optional :content, union: -> { Courier::InboundBulkMessage::Content }, nil?: true

      # @!attribute data
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :data, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

      # @!attribute locale
      #
      #   @return [Hash{Symbol=>Hash{Symbol=>Object}}, nil]
      optional :locale,
               Courier::Internal::Type::HashOf[Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]],
               nil?: true

      # @!attribute message
      #   A send-style message to send to each user's `to`. When set, the job sends this
      #   and ignores `event`.
      #
      #   @return [Courier::Models::InboundBulkMessage::Message, nil]
      optional :message, -> { Courier::InboundBulkMessage::Message }

      # @!attribute override
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :override, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

      # @!attribute template
      #   @deprecated
      #
      #   Ignored. To send a template, put it in `message.template` instead of setting
      #   `event`.
      #
      #   @return [String, nil]
      optional :template, String, nil?: true

      # @!method initialize(event:, brand: nil, content: nil, data: nil, locale: nil, message: nil, override: nil, template: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::InboundBulkMessage} for more details.
      #
      #   The message every user in the job gets. By default the job sends the template
      #   that `event` maps to, to each user's `recipient`. Set `message` instead to send
      #   a send-style message (a `template` or `content`) to each user's `to`. `event` is
      #   still required then, but ignored.
      #
      #   @param event [String] An event ID mapped to a template (for example `welcome-email`), or a template ID
      #
      #   @param brand [String, nil]
      #
      #   @param content [Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent, nil] Ignored. To send Elemental content, put it in `message.content` instead of setti
      #
      #   @param data [Hash{Symbol=>Object}, nil]
      #
      #   @param locale [Hash{Symbol=>Hash{Symbol=>Object}}, nil]
      #
      #   @param message [Courier::Models::InboundBulkMessage::Message] A send-style message to send to each user's `to`. When set, the job sends this a
      #
      #   @param override [Hash{Symbol=>Object}, nil]
      #
      #   @param template [String, nil] Ignored. To send a template, put it in `message.template` instead of setting `ev

      # @deprecated
      #
      # Ignored. To send Elemental content, put it in `message.content` instead of
      # setting `event`.
      #
      # @see Courier::Models::InboundBulkMessage#content
      module Content
        extend Courier::Internal::Type::Union

        # Syntactic sugar to provide a fast shorthand for Courier Elemental Blocks.
        variant -> { Courier::ElementalContentSugar }

        variant -> { Courier::ElementalContent }

        # @!method self.variants
        #   @return [Array(Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent)]
      end

      # @see Courier::Models::InboundBulkMessage#message
      class Message < Courier::Internal::Type::BaseModel
        # @!attribute brand_id
        #
        #   @return [String, nil]
        optional :brand_id, String

        # @!attribute channels
        #
        #   @return [Hash{Symbol=>Courier::Models::Channel}, nil]
        optional :channels, -> { Courier::Internal::Type::HashOf[Courier::Channel] }

        # @!attribute content
        #   Elemental content to send instead of a template.
        #
        #   @return [Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent, nil]
        optional :content, union: -> { Courier::InboundBulkMessage::Message::Content }

        # @!attribute data
        #   Data for every user, merged with each user's own `data`.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :data, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]

        # @!attribute metadata
        #
        #   @return [Courier::Models::InboundBulkMessage::Message::Metadata, nil]
        optional :metadata, -> { Courier::InboundBulkMessage::Message::Metadata }

        # @!attribute providers
        #
        #   @return [Hash{Symbol=>Courier::Models::MessageProvidersType}, nil]
        optional :providers, -> { Courier::Internal::Type::HashOf[Courier::MessageProvidersType] }

        # @!attribute routing
        #
        #   @return [Courier::Models::MessageRouting, nil]
        optional :routing, -> { Courier::MessageRouting }

        # @!attribute template
        #   Template ID or alias to send.
        #
        #   @return [String, nil]
        optional :template, String

        # @!method initialize(brand_id: nil, channels: nil, content: nil, data: nil, metadata: nil, providers: nil, routing: nil, template: nil)
        #   A send-style message to send to each user's `to`. When set, the job sends this
        #   and ignores `event`.
        #
        #   @param brand_id [String]
        #
        #   @param channels [Hash{Symbol=>Courier::Models::Channel}]
        #
        #   @param content [Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent] Elemental content to send instead of a template.
        #
        #   @param data [Hash{Symbol=>Object}] Data for every user, merged with each user's own `data`.
        #
        #   @param metadata [Courier::Models::InboundBulkMessage::Message::Metadata]
        #
        #   @param providers [Hash{Symbol=>Courier::Models::MessageProvidersType}]
        #
        #   @param routing [Courier::Models::MessageRouting]
        #
        #   @param template [String] Template ID or alias to send.

        # Elemental content to send instead of a template.
        #
        # @see Courier::Models::InboundBulkMessage::Message#content
        module Content
          extend Courier::Internal::Type::Union

          # Syntactic sugar to provide a fast shorthand for Courier Elemental Blocks.
          variant -> { Courier::ElementalContentSugar }

          variant -> { Courier::ElementalContent }

          # @!method self.variants
          #   @return [Array(Courier::Models::ElementalContentSugar, Courier::Models::ElementalContent)]
        end

        # @see Courier::Models::InboundBulkMessage::Message#metadata
        class Metadata < Courier::Internal::Type::BaseModel
          # @!attribute event
          #
          #   @return [String, nil]
          optional :event, String, nil?: true

          # @!attribute tags
          #
          #   @return [Array<String>, nil]
          optional :tags, Courier::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute trace_id
          #
          #   @return [String, nil]
          optional :trace_id, String, nil?: true

          # @!attribute utm
          #
          #   @return [Courier::Models::Utm, nil]
          optional :utm, -> { Courier::Utm }, nil?: true

          # @!method initialize(event: nil, tags: nil, trace_id: nil, utm: nil)
          #   @param event [String, nil]
          #   @param tags [Array<String>, nil]
          #   @param trace_id [String, nil]
          #   @param utm [Courier::Models::Utm, nil]
        end
      end
    end
  end
end
