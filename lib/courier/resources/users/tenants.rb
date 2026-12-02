# frozen_string_literal: true

module Courier
  module Resources
    class Users
      # Associate a user with one or more tenants, and read or remove those
      # associations.
      class Tenants
        # Some parameter documentations has been truncated, see
        # {Courier::Models::Users::TenantListParams} for more details.
        #
        # Returns the tenants a user belongs to, with cursor paging. A user can belong to
        # many tenants, each with its own profile and preferences.
        #
        # @overload list(user_id, cursor: nil, limit: nil, request_options: {})
        #
        # @param user_id [String] Id of the user to retrieve all associated tenants for.
        #
        # @param cursor [String, nil] Continue the pagination with the next cursor
        #
        # @param limit [Integer, nil] The number of accounts to return
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Courier::Models::Users::TenantListResponse]
        #
        # @see Courier::Models::Users::TenantListParams
        def list(user_id, params = {})
          parsed, options = Courier::Users::TenantListParams.dump_request(params)
          query = Courier::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["users/%1$s/tenants", user_id],
            query: query,
            model: Courier::Models::Users::TenantListResponse,
            options: options
          )
        end

        # Replaces all of a user's tenant memberships with the tenants you list, each
        # optionally with a per-tenant profile that overrides their workspace profile. The
        # user is removed from every tenant that isn't in the list. To add a user to one
        # tenant and keep their other memberships, use
        # `PUT /users/{user_id}/tenants/{tenant_id}`.
        #
        # @overload add_multiple(user_id, tenants:, request_options: {})
        #
        # @param user_id [String] The user's ID. This can be any uniquely identifiable string.
        #
        # @param tenants [Array<Courier::Models::TenantAssociation>]
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Users::TenantAddMultipleParams
        def add_multiple(user_id, params)
          parsed, options = Courier::Users::TenantAddMultipleParams.dump_request(params)
          @client.request(
            method: :put,
            path: ["users/%1$s/tenants", user_id],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # Adds a user to one tenant, optionally with a tenant-specific profile that
        # overrides their workspace profile for sends in that tenant.
        #
        # @overload add_single(tenant_id, user_id:, profile: nil, request_options: {})
        #
        # @param tenant_id [String] Path param: Id of the tenant the user should be added to.
        #
        # @param user_id [String] Path param: Id of the user to be added to the supplied tenant.
        #
        # @param profile [Hash{Symbol=>Object}, nil] Body param
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Users::TenantAddSingleParams
        def add_single(tenant_id, params)
          parsed, options = Courier::Users::TenantAddSingleParams.dump_request(params)
          user_id =
            parsed.delete(:user_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :put,
            path: ["users/%1$s/tenants/%2$s", user_id, tenant_id],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # Removes a user from every tenant they belong to in one call. Their
        # workspace-level profile is a separate resource.
        #
        # @overload remove_all(user_id, request_options: {})
        #
        # @param user_id [String] Id of the user to be removed from the supplied tenant.
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Users::TenantRemoveAllParams
        def remove_all(user_id, params = {})
          @client.request(
            method: :delete,
            path: ["users/%1$s/tenants", user_id],
            model: NilClass,
            options: params[:request_options]
          )
        end

        # Removes a user from one tenant. Their other tenant memberships and workspace
        # profile are managed through separate endpoints.
        #
        # @overload remove_single(tenant_id, user_id:, request_options: {})
        #
        # @param tenant_id [String] Id of the tenant the user should be removed from.
        #
        # @param user_id [String] Id of the user to be removed from the supplied tenant.
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Users::TenantRemoveSingleParams
        def remove_single(tenant_id, params)
          parsed, options = Courier::Users::TenantRemoveSingleParams.dump_request(params)
          user_id =
            parsed.delete(:user_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["users/%1$s/tenants/%2$s", user_id, tenant_id],
            model: NilClass,
            options: options
          )
        end

        # @api private
        #
        # @param client [Courier::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
