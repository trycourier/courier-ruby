# typed: strong

module Courier
  module Models
    class BulkCreateJobParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Courier::BulkCreateJobParams, Courier::Internal::AnyHash)
        end

      # The message every user in the job gets. By default the job sends the template
      # that `event` maps to, to each user's `recipient`. Set `message` instead to send
      # a send-style message (a `template` or `content`) to each user's `to`. `event` is
      # still required then, but ignored.
      sig { returns(Courier::InboundBulkMessage) }
      attr_reader :message

      sig { params(message: Courier::InboundBulkMessage::OrHash).void }
      attr_writer :message

      sig do
        params(
          message: Courier::InboundBulkMessage::OrHash,
          request_options: Courier::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The message every user in the job gets. By default the job sends the template
        # that `event` maps to, to each user's `recipient`. Set `message` instead to send
        # a send-style message (a `template` or `content`) to each user's `to`. `event` is
        # still required then, but ignored.
        message:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            message: Courier::InboundBulkMessage,
            request_options: Courier::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
