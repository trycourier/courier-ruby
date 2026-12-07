# frozen_string_literal: true

module Courier
  module Models
    class ElementalListNodeWithType < Courier::Models::ElementalListNode
      # @!attribute type
      #
      #   @return [Symbol, Courier::Models::ElementalListNodeWithType::Type, nil]
      optional :type, enum: -> { Courier::ElementalListNodeWithType::Type }

      # @!method initialize(type: nil)
      #   Renders an ordered (numbered) or unordered (bulleted) list. Each child is a
      #   `list-item`. Lists nest up to 5 levels deep.
      #
      #   @param type [Symbol, Courier::Models::ElementalListNodeWithType::Type]

      module Type
        extend Courier::Internal::Type::Enum

        LIST = :list

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
