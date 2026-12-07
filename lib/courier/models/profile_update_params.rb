# frozen_string_literal: true

module Courier
  module Models
    # @see Courier::Resources::Profiles#update
    class ProfileUpdateParams < Courier::Internal::Type::BaseModel
      extend Courier::Internal::Type::RequestParameters::Converter
      include Courier::Internal::Type::RequestParameters

      # @!attribute user_id
      #
      #   @return [String]
      required :user_id, String

      # @!attribute patch
      #   List of patch operations to apply to the profile.
      #
      #   @return [Array<Courier::Models::ProfileUpdateParams::Patch>]
      required :patch, -> { Courier::Internal::Type::ArrayOf[Courier::ProfileUpdateParams::Patch] }

      # @!method initialize(user_id:, patch:, request_options: {})
      #   @param user_id [String]
      #
      #   @param patch [Array<Courier::Models::ProfileUpdateParams::Patch>] List of patch operations to apply to the profile.
      #
      #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]

      class Patch < Courier::Internal::Type::BaseModel
        # @!attribute op
        #   The operation to perform: `add`, `remove`, `replace`, `move`, `copy` or `test`.
        #
        #   @return [String]
        required :op, String

        # @!attribute path
        #   The JSON Pointer to the part of the profile to operate on, such as `/email`.
        #
        #   @return [String]
        required :path, String

        # @!attribute from
        #   The JSON Pointer to copy or move from, for `move` and `copy`.
        #
        #   @return [String, nil]
        optional :from, String

        # @!attribute value
        #   The value for `add`, `replace` and `test`, as any JSON value: a string, number,
        #   boolean, object, array or null. `remove`, `move` and `copy` take no value.
        #
        #   @return [Object, nil]
        optional :value, Courier::Internal::Type::Unknown

        # @!method initialize(op:, path:, from: nil, value: nil)
        #   Some parameter documentations has been truncated, see
        #   {Courier::Models::ProfileUpdateParams::Patch} for more details.
        #
        #   One JSON Patch (RFC 6902) operation.
        #
        #   @param op [String] The operation to perform: `add`, `remove`, `replace`, `move`, `copy` or `test`.
        #
        #   @param path [String] The JSON Pointer to the part of the profile to operate on, such as `/email`.
        #
        #   @param from [String] The JSON Pointer to copy or move from, for `move` and `copy`.
        #
        #   @param value [Object] The value for `add`, `replace` and `test`, as any JSON value: a string, number,
      end
    end
  end
end
