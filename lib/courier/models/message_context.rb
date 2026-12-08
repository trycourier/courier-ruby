# frozen_string_literal: true

module Courier
  module Models
    class MessageContext < Courier::Internal::Type::BaseModel
      # @!attribute tenant_id
      #   Tenant id used to load brand/default preferences/context. Also selects the
      #   tenant whose template a `tenant/<template_id>` send renders.
      #
      #   @return [String, nil]
      optional :tenant_id, String, nil?: true

      # @!method initialize(tenant_id: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::MessageContext} for more details.
      #
      #   @param tenant_id [String, nil] Tenant id used to load brand/default preferences/context. Also selects the tenan
    end
  end
end
