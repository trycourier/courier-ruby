# typed: strong

module Courier
  module Resources
    # Configure the channel providers Courier delivers through, and browse the
    # provider types it supports.
    class Providers
      # Configure the channel providers Courier delivers through, and browse the
      # provider types it supports.
      sig { returns(Courier::Resources::Providers::Catalog) }
      attr_reader :catalog

      # Configures a provider integration from a Courier provider key and its settings.
      # Check the catalog endpoint for the schema each provider expects.
      sig do
        params(
          provider: String,
          alias_: String,
          settings: T::Hash[Symbol, T.anything],
          title: String,
          idempotency_key: String,
          x_idempotency_expiration: String,
          request_options: Courier::RequestOptions::OrHash
        ).returns(Courier::Provider)
      end
      def create(
        # Body param: The provider key identifying the type (e.g. "sendgrid", "twilio").
        # Must be a known Courier provider — see the catalog endpoint for valid keys.
        provider:,
        # Body param: Optional alias for this configuration.
        alias_: nil,
        # Body param: Provider-specific settings (snake_case keys). Defaults to an empty
        # object when omitted. Use the catalog endpoint to discover required fields for a
        # given provider — omitting a required field returns a 400 validation error. Set
        # `rate_limit` to cap this configuration's send rate:
        # `{ "rate": <number greater than 0>, "period": "second" | "minute" | "hour" }`,
        # e.g. `{ "rate": 0.5, "period": "minute" }` for one send every 2 minutes. The
        # interval between sends (`period` divided by `rate`) must be from 1 millisecond
        # to 12 hours, otherwise the request returns a 400 `InvalidRateLimit` error. The
        # limit applies per configuration and per environment (a test-environment
        # configuration has its own limit). Sends above the rate are queued, not dropped,
        # and changes take up to 60 seconds to apply. It has no effect on observability or
        # CDP integrations, which do not send messages. Omit it or set it to null for no
        # limit.
        settings: nil,
        # Body param: Optional display title. Omit to use "Default Configuration".
        title: nil,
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

      # Returns one configured provider by id, including its channel, provider key,
      # alias, title, and current settings.
      sig do
        params(
          id: String,
          request_options: Courier::RequestOptions::OrHash
        ).returns(Courier::Provider)
      end
      def retrieve(
        # A unique identifier of the provider configuration.
        id,
        request_options: {}
      )
      end

      # Replaces a provider's configuration in full, clearing any field you omit rather
      # than merging it. Send the complete settings object.
      sig do
        params(
          id: String,
          provider: String,
          alias_: String,
          settings: T::Hash[Symbol, T.anything],
          title: String,
          request_options: Courier::RequestOptions::OrHash
        ).returns(Courier::Provider)
      end
      def update(
        # A unique identifier of the provider configuration to update.
        id,
        # The provider key identifying the type. Required on every request because it
        # selects the provider-specific settings schema for validation.
        provider:,
        # Updated alias. Omit to clear.
        alias_: nil,
        # Provider-specific settings (snake_case keys). Replaces the full settings object
        # — omitted settings fields are removed. Use the catalog endpoint to check
        # required fields. Set `rate_limit` to cap this configuration's send rate:
        # `{ "rate": <number greater than 0>, "period": "second" | "minute" | "hour" }`,
        # e.g. `{ "rate": 0.5, "period": "minute" }` for one send every 2 minutes. The
        # interval between sends (`period` divided by `rate`) must be from 1 millisecond
        # to 12 hours, otherwise the request returns a 400 `InvalidRateLimit` error. The
        # limit applies per configuration and per environment (a test-environment
        # configuration has its own limit). Sends above the rate are queued, not dropped,
        # and changes take up to 60 seconds to apply. It has no effect on observability or
        # CDP integrations, which do not send messages. Omitting `rate_limit` or setting
        # it to null removes any existing limit, including one set in Studio.
        settings: nil,
        # Updated display title.
        title: nil,
        request_options: {}
      )
      end

      # Lists the provider integrations configured in the workspace, one entry per
      # channel and provider key with its alias and settings.
      sig do
        params(
          cursor: String,
          request_options: Courier::RequestOptions::OrHash
        ).returns(Courier::Models::ProviderListResponse)
      end
      def list(
        # Opaque cursor for fetching the next page.
        cursor: nil,
        request_options: {}
      )
      end

      # Deletes a provider configuration. A template that uses the provider directly
      # blocks the delete with a 409. Routing strategies that name the provider block it
      # only in a production environment. In any other environment the delete goes ahead
      # and updates those strategies: the provider is removed from each one, and a
      # strategy left with no providers is unlinked from every template that uses it and
      # then archived. To keep a strategy, change it before deleting the provider.
      sig do
        params(
          id: String,
          request_options: Courier::RequestOptions::OrHash
        ).void
      end
      def delete(
        # A unique identifier of the provider configuration to delete.
        id,
        request_options: {}
      )
      end

      # Applies JSON Patch (RFC 6902) operations to a provider configuration and keeps
      # every field the operations don't touch. Paths address the provider as it is
      # returned: /title, /alias and /settings/<key>. The operations apply in order, and
      # if one fails, nothing is saved.
      sig do
        params(
          id: String,
          patch: T::Array[Courier::ProviderPatchParams::Patch::OrHash],
          request_options: Courier::RequestOptions::OrHash
        ).returns(Courier::Provider)
      end
      def patch(
        # A unique identifier of the provider configuration to update.
        id,
        # Operations to apply, in order. Paths address the provider as it is returned:
        # `/title`, `/alias`, `/provider`, and `/settings/<key>` with the snake_case
        # setting keys, including nested paths such as `/settings/rate_limit/rate`. If any
        # operation fails, for example a `test`, nothing is saved and the request returns
        # a 400. The result can't change `provider`, remove `title`, or add other
        # top-level fields. Removing `/alias` clears it.
        patch:,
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
