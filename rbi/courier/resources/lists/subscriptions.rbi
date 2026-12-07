# typed: strong

module Courier
  module Resources
    class Lists
      # Manage static groups of users that you subscribe explicitly, and send to them by
      # list id or list pattern.
      class Subscriptions
        # Returns the users subscribed to a list with paging, each with the preferences
        # recorded for that subscription.
        sig do
          params(
            list_id: String,
            cursor: T.nilable(String),
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::Models::Lists::SubscriptionListResponse)
        end
        def list(
          # A unique identifier representing the list you wish to retrieve.
          list_id,
          # A unique identifier that allows for fetching the next set of list subscriptions
          cursor: nil,
          request_options: {}
        )
        end

        # Subscribes additional users to the list, without modifying existing
        # subscriptions. A user who is already subscribed keeps their stored subscription
        # preferences, and any preferences you send for them are merged into the stored
        # ones: each notification you include is updated, and the others stay as they are.
        # If the list does not exist, it will be automatically created. Returns 409 if the
        # list is archived, or if a subscription keeps changing while it is being updated.
        sig do
          params(
            list_id: String,
            recipients: T::Array[Courier::PutSubscriptionsRecipient::OrHash],
            idempotency_key: String,
            x_idempotency_expiration: String,
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def add(
          # Path param: A unique identifier representing the list you wish to retrieve.
          list_id,
          # Body param
          recipients:,
          # Header param: A unique key that makes this request idempotent. If Courier
          # receives another request with the same `Idempotency-Key`, it returns the stored
          # response from the first request without performing the operation again
          # (including the original status code and any error). Use it to safely retry
          # `POST` requests after network failures without risking duplicate sends. The key
          # is scoped to this endpoint.
          idempotency_key: nil,
          # Header param: How long to keep the idempotency key, in seconds, such as `604800`
          # for one week. Send a number of seconds, not a timestamp or date: the API caps
          # any value at 1 year (`31536000`). Only applies when `Idempotency-Key` is
          # provided. If omitted, the key is retained for 25 hours.
          x_idempotency_expiration: nil,
          request_options: {}
        )
        end

        # Subscribes the users to the list, overwriting existing subscriptions. If the
        # list does not exist, it will be automatically created.
        sig do
          params(
            list_id: String,
            recipients: T::Array[Courier::PutSubscriptionsRecipient::OrHash],
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def subscribe(
          # A unique identifier representing the list you wish to retrieve.
          list_id,
          recipients:,
          request_options: {}
        )
        end

        # Subscribes one user to a list, creating the list if it does not yet exist.
        # Optional preferences apply to this subscription only.
        sig do
          params(
            user_id: String,
            list_id: String,
            preferences: T.nilable(Courier::RecipientPreferences::OrHash),
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def subscribe_user(
          # Path param: A unique identifier representing the recipient associated with the
          # list
          user_id,
          # Path param: A unique identifier representing the list you wish to retrieve.
          list_id:,
          # Body param
          preferences: nil,
          request_options: {}
        )
        end

        # Removes one user's subscription to a list, addressed by list id and user id. The
        # user's profile and other subscriptions are separate resources.
        sig do
          params(
            user_id: String,
            list_id: String,
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def unsubscribe_user(
          # A unique identifier representing the recipient associated with the list
          user_id,
          # A unique identifier representing the list you wish to retrieve.
          list_id:,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Courier::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
