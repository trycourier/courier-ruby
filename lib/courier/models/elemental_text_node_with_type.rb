# frozen_string_literal: true

module Courier
  module Models
    class ElementalTextNodeWithType < Courier::Models::ElementalTextNode
      # @!attribute type
      #
      #   @return [Symbol, Courier::Models::ElementalTextNodeWithType::Type]
      required :type, enum: -> { Courier::ElementalTextNodeWithType::Type }

      # @!method initialize(type:)
      #   Represents a body of text to be rendered inside of the notification.
      #
      #   @param type [Symbol, Courier::Models::ElementalTextNodeWithType::Type]

      module Type
        extend Courier::Internal::Type::Enum

        TEXT = :text

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
