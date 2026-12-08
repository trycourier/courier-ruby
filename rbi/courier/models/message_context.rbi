# typed: strong

module Courier
  module Models
    class MessageContext < Courier::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Courier::MessageContext, Courier::Internal::AnyHash)
        end

      # Tenant id used to load brand/default preferences/context. Also selects the
      # tenant whose template a `tenant/<template_id>` send renders.
      sig { returns(T.nilable(String)) }
      attr_accessor :tenant_id

      sig { params(tenant_id: T.nilable(String)).returns(T.attached_class) }
      def self.new(
        # Tenant id used to load brand/default preferences/context. Also selects the
        # tenant whose template a `tenant/<template_id>` send renders.
        tenant_id: nil
      )
      end

      sig { override.returns({ tenant_id: T.nilable(String) }) }
      def to_hash
      end
    end
  end
end
