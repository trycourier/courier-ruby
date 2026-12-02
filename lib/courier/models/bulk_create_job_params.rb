# frozen_string_literal: true

module Courier
  module Models
    # @see Courier::Resources::Bulk#create_job
    class BulkCreateJobParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      # @!attribute message
      #   The message every user in the job gets. By default the job sends the template
      #   that `event` maps to, to each user's `recipient`. Set `message` instead to send
      #   a send-style message (a `template` or `content`) to each user's `to`. `event` is
      #   still required then, but ignored.
      #
      #   @return [Courier::Models::InboundBulkMessage]
      required :message, -> { Courier::InboundBulkMessage }

      # @!method initialize(message:, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::BulkCreateJobParams} for more details.
      #
      #   @param message [Courier::Models::InboundBulkMessage] The message every user in the job gets. By default the job sends the template th
      #
      #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
