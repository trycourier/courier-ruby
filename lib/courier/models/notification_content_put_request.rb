# frozen_string_literal: true

module Courier
  module Models
    class NotificationContentPutRequest < Courier::Internal::Type::BaseModel
      # @!attribute content
      #   Elemental content payload. It replaces the template's draft content.
      #
      #   @return [Courier::Models::NotificationContentPutRequest::Content]
      required :content, -> { Courier::NotificationContentPutRequest::Content }

      # @!attribute state
      #   Template state. Defaults to `DRAFT`.
      #
      #   @return [Symbol, Courier::Models::NotificationTemplateState, nil]
      optional :state, enum: -> { Courier::NotificationTemplateState }

      # @!method initialize(content:, state: nil)
      #   Request body for replacing the elemental content of a notification template.
      #
      #   @param content [Courier::Models::NotificationContentPutRequest::Content] Elemental content payload. It replaces the template's draft content.
      #
      #   @param state [Symbol, Courier::Models::NotificationTemplateState] Template state. Defaults to `DRAFT`.

      # @see Courier::Models::NotificationContentPutRequest#content
      class Content < Courier::Internal::Type::BaseModel
        # @!attribute elements
        #
        #   @return [Array<Courier::Models::ElementalTextNodeWithType, Courier::Models::ElementalMetaNodeWithType, Courier::Models::ElementalChannelNodeWithType, Courier::Models::ElementalImageNodeWithType, Courier::Models::ElementalActionNodeWithType, Courier::Models::ElementalDividerNodeWithType, Courier::Models::ElementalQuoteNodeWithType, Courier::Models::ElementalListNodeWithType, Courier::Models::ElementalHTMLNodeWithType>]
        required :elements, -> { Courier::Internal::Type::ArrayOf[union: Courier::ElementalNode] }

        # @!attribute version
        #   The Elemental content version. Use `2022-01-01`. A request without it is
        #   rejected.
        #
        #   @return [String]
        required :version, String

        # @!method initialize(elements:, version:)
        #   Some parameter documentations has been truncated, see
        #   {Courier::Models::NotificationContentPutRequest::Content} for more details.
        #
        #   Elemental content payload. It replaces the template's draft content.
        #
        #   @param elements [Array<Courier::Models::ElementalTextNodeWithType, Courier::Models::ElementalMetaNodeWithType, Courier::Models::ElementalChannelNodeWithType, Courier::Models::ElementalImageNodeWithType, Courier::Models::ElementalActionNodeWithType, Courier::Models::ElementalDividerNodeWithType, Courier::Models::ElementalQuoteNodeWithType, Courier::Models::ElementalListNodeWithType, Courier::Models::ElementalHTMLNodeWithType>]
        #
        #   @param version [String] The Elemental content version. Use `2022-01-01`. A request without it is rejecte
      end
    end
  end
end
