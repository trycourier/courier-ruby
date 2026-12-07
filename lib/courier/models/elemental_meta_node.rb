# frozen_string_literal: true

module Courier
  module Models
    class ElementalMetaNode < Courier::Internal::Type::BaseModel
      # @!attribute channels
      #
      #   @return [Array<String>, nil]
      optional :channels, Courier::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute loop_
      #
      #   @return [String, nil]
      optional :loop_, String, api_name: :loop, nil?: true

      # @!attribute ref
      #
      #   @return [String, nil]
      optional :ref, String, nil?: true

      # @!attribute title
      #   The title to be displayed by supported channels. For example, the email subject.
      #   Supports Handlebars, which is how to make it conditional.
      #
      #   @return [String, nil]
      optional :title, String, nil?: true

      # @!method initialize(channels: nil, loop_: nil, ref: nil, title: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalMetaNode} for more details.
      #
      #   The meta element contains information describing the notification that may be
      #   used by a particular channel or provider. One important field is the title field
      #   which will be used as the title for channels that support it. Unlike other
      #   elements, meta does not support `if`. For a conditional subject, use Handlebars
      #   in `title`, for example `{{#if data.isUrgent}}Urgent{{else}}Update{{/if}}`.
      #
      #   @param channels [Array<String>, nil]
      #
      #   @param loop_ [String, nil]
      #
      #   @param ref [String, nil]
      #
      #   @param title [String, nil] The title to be displayed by supported channels. For example, the email subject.
    end
  end
end
