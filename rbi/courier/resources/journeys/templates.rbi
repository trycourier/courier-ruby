# typed: strong

module Courier
  module Resources
    class Journeys
      # Build, version, publish, invoke, and cancel multi-step notification workflows,
      # along with the templates scoped to them.
      class Templates
        # Create a notification template scoped to this journey. Defaults to `DRAFT`
        # state; pass `state: "PUBLISHED"` to publish on create.
        #
        # The content tree must contain exactly one channel block whose `channel` matches
        # the `channel` on the request — a journey-scoped template carries a single
        # channel. Top-level elements, or a block for a different channel, return `400`.
        # The template designer renders only the channel block matching the tab it draws,
        # so content stored without one cannot be opened. An empty `elements` array is
        # accepted.
        sig do
          params(
            template_id: String,
            channel: String,
            notification:
              Courier::JourneyTemplateCreateRequest::Notification::OrHash,
            provider_key: String,
            state: String,
            idempotency_key: String,
            x_idempotency_expiration: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::JourneyTemplateGetResponse)
        end
        def create(
          # Path param: Journey id
          template_id,
          # Body param
          channel:,
          # Body param
          notification:,
          # Body param
          provider_key: nil,
          # Body param
          state: nil,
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

        # Returns a journey's own notification template with its name, brand, subscription
        # topic, and content. Defaults to the published version. Pass `version: draft` for
        # a template that was never published.
        sig do
          params(
            notification_id: String,
            template_id: String,
            version: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::JourneyTemplateGetResponse)
        end
        def retrieve(
          # Path param: Notification template id
          notification_id,
          # Path param: Journey id
          template_id:,
          # Query param: Version to retrieve. One of "draft", "published", or a version
          # string like "v001". Defaults to "published", so a template that was never
          # published needs "draft".
          version: nil,
          request_options: {}
        )
        end

        # List notification templates scoped to this journey. Journey-scoped notification
        # templates can only be referenced from `send` nodes within the same journey.
        sig do
          params(
            template_id: String,
            cursor: String,
            limit: Integer,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::JourneyTemplateListResponse)
        end
        def list(
          # Journey id
          template_id,
          # Pagination cursor from a prior response.
          cursor: nil,
          # Page size. Minimum 1, maximum 100.
          limit: nil,
          request_options: {}
        )
        end

        # Archives one journey's notification template, preventing further sends. Detach
        # any send node referencing it beforehand.
        sig do
          params(
            notification_id: String,
            template_id: String,
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def archive(
          # Notification template id
          notification_id,
          # Journey id
          template_id:,
          request_options: {}
        )
        end

        # Lists the published versions of a template that belongs to a journey, most
        # recent first. Paged by cursor.
        sig do
          params(
            notification_id: String,
            template_id: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::NotificationTemplateVersionListResponse)
        end
        def list_versions(
          # Notification template id
          notification_id,
          # Journey id
          template_id:,
          request_options: {}
        )
        end

        # Publishes a journey-scoped template's draft as a new version. Pass a version
        # instead to roll back the template to an earlier publish.
        sig do
          params(
            notification_id: String,
            template_id: String,
            version: String,
            idempotency_key: String,
            x_idempotency_expiration: String,
            request_options: Courier::RequestOptions::OrHash
          ).void
        end
        def publish(
          # Path param: Notification template id
          notification_id,
          # Path param: Journey id
          template_id:,
          # Body param
          version: nil,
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

        # Replace the elemental content of a journey-scoped notification template.
        # Overwrites all elements in the template draft with the provided content.
        sig do
          params(
            notification_id: String,
            template_id: String,
            content: Courier::NotificationContentPutRequest::Content::OrHash,
            state: Courier::NotificationTemplateState::OrSymbol,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::NotificationContentMutationResponse)
        end
        def put_content(
          # Path param: Notification template id
          notification_id,
          # Path param: Journey id
          template_id:,
          # Body param: Elemental content payload. It replaces the template's draft content.
          content:,
          # Body param: Template state. Defaults to `DRAFT`.
          state: nil,
          request_options: {}
        )
        end

        # Set locale-specific content overrides for a journey-scoped notification
        # template. Each element override must reference an existing element by ID.
        sig do
          params(
            locale_id: String,
            template_id: String,
            notification_id: String,
            elements:
              T::Array[Courier::NotificationLocalePutRequest::Element::OrHash],
            state: Courier::NotificationTemplateState::OrSymbol,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::NotificationContentMutationResponse)
        end
        def put_locale(
          # Path param: Locale code (e.g., `es`, `fr`, `pt-BR`).
          locale_id,
          # Path param: Journey id
          template_id:,
          # Path param: Notification template id
          notification_id:,
          # Body param: Elements with locale-specific content overrides.
          elements:,
          # Body param: Template state. Defaults to `DRAFT`.
          state: nil,
          request_options: {}
        )
        end

        # Replaces the draft content of one journey's notification template. Publish it
        # before send nodes referencing it render the change.
        sig do
          params(
            notification_id: String,
            template_id: String,
            notification:
              Courier::JourneyTemplateReplaceRequest::Notification::OrHash,
            state: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::JourneyTemplateGetResponse)
        end
        def replace(
          # Path param: Notification template id
          notification_id,
          # Path param: Journey id
          template_id:,
          # Body param
          notification:,
          # Body param
          state: nil,
          request_options: {}
        )
        end

        # Returns the Elemental elements and version of a journey-scoped template's
        # content. Compare versions to see what changed between publishes.
        sig do
          params(
            notification_id: String,
            template_id: String,
            version: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(Courier::NotificationContentGetResponse)
        end
        def retrieve_content(
          # Path param: Notification template id
          notification_id,
          # Path param: Journey id
          template_id:,
          # Query param: Accepts `draft`, `published`, or a version string (e.g., `v001`).
          # Defaults to `published`.
          version: nil,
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
