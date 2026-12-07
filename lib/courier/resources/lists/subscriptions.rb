# frozen_string_literal: true

module Courier
  module Resources
    class Lists
      # Manage static groups of users that you subscribe explicitly, and send to them by
      # list id or list pattern.
      class Subscriptions
        # Returns the users subscribed to a list with paging, each with the preferences
        # recorded for that subscription.
        #
        # @overload list(list_id, cursor: nil, request_options: {})
        #
        # @param list_id [String] A unique identifier representing the list you wish to retrieve.
        #
        # @param cursor [String, nil] A unique identifier that allows for fetching the next set of list subscriptions
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Courier::Models::Lists::SubscriptionListResponse]
        #
        # @see Courier::Models::Lists::SubscriptionListParams
        def list(list_id, params = {})
          parsed, options = Courier::Lists::SubscriptionListParams.dump_request(params)
          query = Courier::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["lists/%1$s/subscriptions", list_id],
            query: query,
            model: Courier::Models::Lists::SubscriptionListResponse,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Courier::Models::Lists::SubscriptionAddParams} for more details.
        #
        # Subscribes additional users to the list, without modifying existing
        # subscriptions. A user who is already subscribed keeps their stored subscription
        # preferences, and any preferences you send for them are merged into the stored
        # ones: each notification you include is updated, and the others stay as they are.
        # If the list does not exist, it will be automatically created. Returns 409 if the
        # list is archived, or if a subscription keeps changing while it is being updated.
        #
        # @overload add(list_id, recipients:, idempotency_key: nil, x_idempotency_expiration: nil, request_options: {})
        #
        # @param list_id [String] Path param: A unique identifier representing the list you wish to retrieve.
        #
        # @param recipients [Array<Courier::Models::PutSubscriptionsRecipient>] Body param
        #
        # @param idempotency_key [String] Header param: A unique key that makes this request idempotent. If Courier receiv
        #
        # @param x_idempotency_expiration [String] Header param: How long to keep the idempotency key, in seconds, such as `604800`
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Lists::SubscriptionAddParams
        def add(list_id, params)
          parsed, options = Courier::Lists::SubscriptionAddParams.dump_request(params)
          header_params =
            {idempotency_key: "idempotency-key", x_idempotency_expiration: "x-idempotency-expiration"}
          @client.request(
            method: :post,
            path: ["lists/%1$s/subscriptions", list_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: NilClass,
            options: options
          )
        end

        # Subscribes the users to the list, overwriting existing subscriptions. If the
        # list does not exist, it will be automatically created.
        #
        # @overload subscribe(list_id, recipients:, request_options: {})
        #
        # @param list_id [String] A unique identifier representing the list you wish to retrieve.
        #
        # @param recipients [Array<Courier::Models::PutSubscriptionsRecipient>]
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Lists::SubscriptionSubscribeParams
        def subscribe(list_id, params)
          parsed, options = Courier::Lists::SubscriptionSubscribeParams.dump_request(params)
          @client.request(
            method: :put,
            path: ["lists/%1$s/subscriptions", list_id],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # Some parameter documentations has been truncated, see
        # {Courier::Models::Lists::SubscriptionSubscribeUserParams} for more details.
        #
        # Subscribes one user to a list, creating the list if it does not yet exist.
        # Optional preferences apply to this subscription only.
        #
        # @overload subscribe_user(user_id, list_id:, preferences: nil, request_options: {})
        #
        # @param user_id [String] Path param: A unique identifier representing the recipient associated with the l
        #
        # @param list_id [String] Path param: A unique identifier representing the list you wish to retrieve.
        #
        # @param preferences [Courier::Models::RecipientPreferences, nil] Body param
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Lists::SubscriptionSubscribeUserParams
        def subscribe_user(user_id, params)
          parsed, options = Courier::Lists::SubscriptionSubscribeUserParams.dump_request(params)
          list_id =
            parsed.delete(:list_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :put,
            path: ["lists/%1$s/subscriptions/%2$s", list_id, user_id],
            body: parsed,
            model: NilClass,
            options: options
          )
        end

        # Removes one user's subscription to a list, addressed by list id and user id. The
        # user's profile and other subscriptions are separate resources.
        #
        # @overload unsubscribe_user(user_id, list_id:, request_options: {})
        #
        # @param user_id [String] A unique identifier representing the recipient associated with the list
        #
        # @param list_id [String] A unique identifier representing the list you wish to retrieve.
        #
        # @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Courier::Models::Lists::SubscriptionUnsubscribeUserParams
        def unsubscribe_user(user_id, params)
          parsed, options = Courier::Lists::SubscriptionUnsubscribeUserParams.dump_request(params)
          list_id =
            parsed.delete(:list_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          @client.request(
            method: :delete,
            path: ["lists/%1$s/subscriptions/%2$s", list_id, user_id],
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
