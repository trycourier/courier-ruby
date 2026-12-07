# typed: strong

module Courier
  module Models
    class ProfileUpdateParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Courier::ProfileUpdateParams, Courier::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :user_id

      # List of patch operations to apply to the profile.
      sig { returns(T::Array[Courier::ProfileUpdateParams::Patch]) }
      attr_accessor :patch

      sig do
        params(
          user_id: String,
          patch: T::Array[Courier::ProfileUpdateParams::Patch::OrHash],
          request_options: Courier::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        user_id:,
        # List of patch operations to apply to the profile.
        patch:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            user_id: String,
            patch: T::Array[Courier::ProfileUpdateParams::Patch],
            request_options: Courier::RequestOptions
          }
        )
      end
      def to_hash
      end

      class Patch < Courier::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Courier::ProfileUpdateParams::Patch,
              Courier::Internal::AnyHash
            )
          end

        # The operation to perform: `add`, `remove`, `replace`, `move`, `copy` or `test`.
        sig { returns(String) }
        attr_accessor :op

        # The JSON Pointer to the part of the profile to operate on, such as `/email`.
        sig { returns(String) }
        attr_accessor :path

        # The JSON Pointer to copy or move from, for `move` and `copy`.
        sig { returns(T.nilable(String)) }
        attr_reader :from

        sig { params(from: String).void }
        attr_writer :from

        # The value for `add`, `replace` and `test`, as any JSON value: a string, number,
        # boolean, object, array or null. `remove`, `move` and `copy` take no value.
        sig { returns(T.nilable(T.anything)) }
        attr_reader :value

        sig { params(value: T.anything).void }
        attr_writer :value

        # One JSON Patch (RFC 6902) operation.
        sig do
          params(
            op: String,
            path: String,
            from: String,
            value: T.anything
          ).returns(T.attached_class)
        end
        def self.new(
          # The operation to perform: `add`, `remove`, `replace`, `move`, `copy` or `test`.
          op:,
          # The JSON Pointer to the part of the profile to operate on, such as `/email`.
          path:,
          # The JSON Pointer to copy or move from, for `move` and `copy`.
          from: nil,
          # The value for `add`, `replace` and `test`, as any JSON value: a string, number,
          # boolean, object, array or null. `remove`, `move` and `copy` take no value.
          value: nil
        )
        end

        sig do
          override.returns(
            { op: String, path: String, from: String, value: T.anything }
          )
        end
        def to_hash
        end
      end
    end
  end
end
