# frozen_string_literal: true

module Courier
  module Models
    module Automations
      # @see Courier::Resources::Automations::Invoke#invoke_ad_hoc
      class InvokeInvokeAdHocParams < Courier::Internal::Type::BaseModel
        extend Courier::Internal::Type::RequestParameters::Converter
        include Courier::Internal::Type::RequestParameters

        # @!attribute automation
        #
        #   @return [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation]
        required :automation, -> { Courier::Automations::InvokeInvokeAdHocParams::Automation }

        # @!attribute brand
        #
        #   @return [String, nil]
        optional :brand, String, nil?: true

        # @!attribute data
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :data, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

        # @!attribute profile
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :profile, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

        # @!attribute recipient
        #
        #   @return [String, nil]
        optional :recipient, String, nil?: true

        # @!attribute template
        #
        #   @return [String, nil]
        optional :template, String, nil?: true

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_idempotency_expiration
        #
        #   @return [String, nil]
        optional :x_idempotency_expiration, String

        # @!method initialize(automation:, brand: nil, data: nil, profile: nil, recipient: nil, template: nil, idempotency_key: nil, x_idempotency_expiration: nil, request_options: {})
        #   @param automation [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation]
        #   @param brand [String, nil]
        #   @param data [Hash{Symbol=>Object}, nil]
        #   @param profile [Hash{Symbol=>Object}, nil]
        #   @param recipient [String, nil]
        #   @param template [String, nil]
        #   @param idempotency_key [String]
        #   @param x_idempotency_expiration [String]
        #   @param request_options [Courier::RequestOptions, Hash{Symbol=>Object}]

        class Automation < Courier::Internal::Type::BaseModel
          # @!attribute steps
          #
          #   @return [Array<Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep>]
          required :steps,
                   -> { Courier::Internal::Type::ArrayOf[union: Courier::Automations::InvokeInvokeAdHocParams::Automation::Step] }

          # @!attribute cancelation_token
          #
          #   @return [String, nil]
          optional :cancelation_token, String, nil?: true

          # @!method initialize(steps:, cancelation_token: nil)
          #   @param steps [Array<Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep>]
          #   @param cancelation_token [String, nil]

          module Step
            extend Courier::Internal::Type::Union

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep }

            variant -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep }

            class AutomationDelayStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action }

              # @!attribute duration
              #
              #   @return [String, nil]
              optional :duration, String, nil?: true

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!attribute until_
              #
              #   @return [String, nil]
              optional :until_, String, api_name: :until, nil?: true

              # @!method initialize(action:, duration: nil, if_: nil, ref: nil, until_: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action]
              #
              #   @param duration [String, nil]
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.
              #
              #   @param until_ [String, nil]

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep#action
              module Action
                extend Courier::Internal::Type::Enum

                DELAY = :delay

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AutomationSendStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action }

              # @!attribute brand
              #
              #   @return [String, nil]
              optional :brand, String, nil?: true

              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :data, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

              # @!attribute idempotency_expiry
              #   When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              #   an ISO 8601 date string.
              #
              #   @return [String, nil]
              optional :idempotency_expiry, String, nil?: true

              # @!attribute idempotency_key
              #   An idempotency key for the send this step makes, so the step sends at most once
              #   for the key.
              #
              #   @return [String, nil]
              optional :idempotency_key, String, nil?: true

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute override
              #   An object merged into the request Courier sends to the provider, to override
              #   properties or to use provider features Courier doesn't support natively.
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :override,
                       Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown],
                       nil?: true

              # @!attribute profile
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :profile, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

              # @!attribute recipient
              #
              #   @return [String, nil]
              optional :recipient, String, nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!attribute template
              #
              #   @return [String, nil]
              optional :template, String, nil?: true

              # @!method initialize(action:, brand: nil, data: nil, idempotency_expiry: nil, idempotency_key: nil, if_: nil, override: nil, profile: nil, recipient: nil, ref: nil, template: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action]
              #
              #   @param brand [String, nil]
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param idempotency_expiry [String, nil] When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              #
              #   @param idempotency_key [String, nil] An idempotency key for the send this step makes, so the step sends at most once
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param override [Hash{Symbol=>Object}, nil] An object merged into the request Courier sends to the provider, to override pro
              #
              #   @param profile [Hash{Symbol=>Object}, nil]
              #
              #   @param recipient [String, nil]
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.
              #
              #   @param template [String, nil]

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep#action
              module Action
                extend Courier::Internal::Type::Enum

                SEND = :send

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AutomationSendListStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action }

              # @!attribute list
              #
              #   @return [String]
              required :list, String

              # @!attribute brand
              #
              #   @return [String, nil]
              optional :brand, String, nil?: true

              # @!attribute data
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :data, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

              # @!attribute data_source
              #   Fetches data from a webhook for each subscriber before the send.
              #
              #   @return [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource, nil]
              optional :data_source,
                       -> {
                         Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource
                       },
                       nil?: true

              # @!attribute idempotency_expiry
              #   When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              #   an ISO 8601 date string.
              #
              #   @return [String, nil]
              optional :idempotency_expiry, String, nil?: true

              # @!attribute idempotency_key
              #   An idempotency key for the send this step makes, so the step sends at most once
              #   for the key.
              #
              #   @return [String, nil]
              optional :idempotency_key, String, nil?: true

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute override
              #   An object merged into the request Courier sends to the provider, to override
              #   properties or to use provider features Courier doesn't support natively.
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :override,
                       Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown],
                       nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!attribute skip_condition
              #   A boolean expression that skips the send when it is true.
              #
              #   @return [String, nil]
              optional :skip_condition, String, nil?: true

              # @!attribute template
              #   The notification template to send to each subscriber. Leave it out to use the
              #   `template` set on the automation invoke request.
              #
              #   @return [String, nil]
              optional :template, String, nil?: true

              # @!method initialize(action:, list:, brand: nil, data: nil, data_source: nil, idempotency_expiry: nil, idempotency_key: nil, if_: nil, override: nil, ref: nil, skip_condition: nil, template: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action]
              #
              #   @param list [String]
              #
              #   @param brand [String, nil]
              #
              #   @param data [Hash{Symbol=>Object}, nil]
              #
              #   @param data_source [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource, nil] Fetches data from a webhook for each subscriber before the send.
              #
              #   @param idempotency_expiry [String, nil] When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              #
              #   @param idempotency_key [String, nil] An idempotency key for the send this step makes, so the step sends at most once
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param override [Hash{Symbol=>Object}, nil] An object merged into the request Courier sends to the provider, to override pro
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.
              #
              #   @param skip_condition [String, nil] A boolean expression that skips the send when it is true.
              #
              #   @param template [String, nil] The notification template to send to each subscriber. Leave it out to use the `t

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep#action
              module Action
                extend Courier::Internal::Type::Enum

                SEND_LIST = :"send-list"

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep#data_source
              class DataSource < Courier::Internal::Type::BaseModel
                # @!attribute merge_strategy
                #
                #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy]
                required :merge_strategy,
                         enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy }

                # @!attribute webhook
                #
                #   @return [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook]
                required :webhook,
                         -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook }

                # @!method initialize(merge_strategy:, webhook:)
                #   Fetches data from a webhook for each subscriber before the send.
                #
                #   @param merge_strategy [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy]
                #   @param webhook [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook]

                # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource#merge_strategy
                module MergeStrategy
                  extend Courier::Internal::Type::Enum

                  REPLACE = :replace
                  OVERWRITE = :overwrite
                  SOFT_MERGE = :"soft-merge"
                  NONE = :none

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource#webhook
                class Webhook < Courier::Internal::Type::BaseModel
                  # @!attribute method_
                  #
                  #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method]
                  required :method_,
                           enum: -> {
                             Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method
                           },
                           api_name: :method

                  # @!attribute url
                  #
                  #   @return [String]
                  required :url, String

                  # @!attribute body
                  #
                  #   @return [String, nil]
                  optional :body, String, nil?: true

                  # @!attribute headers
                  #
                  #   @return [Hash{Symbol=>String}, nil]
                  optional :headers, Courier::Internal::Type::HashOf[String], nil?: true

                  # @!method initialize(method_:, url:, body: nil, headers: nil)
                  #   @param method_ [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method]
                  #   @param url [String]
                  #   @param body [String, nil]
                  #   @param headers [Hash{Symbol=>String}, nil]

                  # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook#method_
                  module Method
                    extend Courier::Internal::Type::Enum

                    GET = :GET
                    POST = :POST
                    PUT = :PUT
                    PATCH = :PATCH
                    DELETE = :DELETE

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end
              end
            end

            class AutomationUpdateProfileStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action }

              # @!attribute profile
              #
              #   @return [Hash{Symbol=>Object}]
              required :profile, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown]

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute merge
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge, nil]
              optional :merge,
                       enum: -> {
                         Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge
                       },
                       nil?: true

              # @!attribute recipient_id
              #
              #   @return [String, nil]
              optional :recipient_id, String, nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!method initialize(action:, profile:, if_: nil, merge: nil, recipient_id: nil, ref: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action]
              #
              #   @param profile [Hash{Symbol=>Object}]
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param merge [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge, nil]
              #
              #   @param recipient_id [String, nil]
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep#action
              module Action
                extend Courier::Internal::Type::Enum

                UPDATE_PROFILE = :"update-profile"

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep#merge
              module Merge
                extend Courier::Internal::Type::Enum

                NONE = :none
                OVERWRITE = :overwrite
                SOFT_MERGE = :"soft-merge"
                REPLACE = :replace

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AutomationCancelStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action }

              # @!attribute cancelation_token
              #
              #   @return [String]
              required :cancelation_token, String

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!method initialize(action:, cancelation_token:, if_: nil, ref: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action]
              #
              #   @param cancelation_token [String]
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep#action
              module Action
                extend Courier::Internal::Type::Enum

                CANCEL = :cancel

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AutomationFetchDataStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action }

              # @!attribute webhook
              #
              #   @return [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook]
              required :webhook,
                       -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook }

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute merge_strategy
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy, nil]
              optional :merge_strategy,
                       enum: -> {
                         Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy
                       },
                       nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!method initialize(action:, webhook:, if_: nil, merge_strategy: nil, ref: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action]
              #
              #   @param webhook [Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook]
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param merge_strategy [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy, nil]
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep#action
              module Action
                extend Courier::Internal::Type::Enum

                FETCH_DATA = :"fetch-data"

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep#webhook
              class Webhook < Courier::Internal::Type::BaseModel
                # @!attribute method_
                #
                #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method]
                required :method_,
                         enum: -> {
                           Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method
                         },
                         api_name: :method

                # @!attribute url
                #
                #   @return [String]
                required :url, String

                # @!attribute body
                #
                #   @return [String, nil]
                optional :body, String, nil?: true

                # @!attribute headers
                #
                #   @return [Hash{Symbol=>String}, nil]
                optional :headers, Courier::Internal::Type::HashOf[String], nil?: true

                # @!method initialize(method_:, url:, body: nil, headers: nil)
                #   @param method_ [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method]
                #   @param url [String]
                #   @param body [String, nil]
                #   @param headers [Hash{Symbol=>String}, nil]

                # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook#method_
                module Method
                  extend Courier::Internal::Type::Enum

                  GET = :GET
                  POST = :POST
                  PUT = :PUT
                  PATCH = :PATCH
                  DELETE = :DELETE

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep#merge_strategy
              module MergeStrategy
                extend Courier::Internal::Type::Enum

                REPLACE = :replace
                OVERWRITE = :overwrite
                SOFT_MERGE = :"soft-merge"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class AutomationInvokeStep < Courier::Internal::Type::BaseModel
              # @!attribute action
              #
              #   @return [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action]
              required :action,
                       enum: -> { Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action }

              # @!attribute template
              #
              #   @return [String]
              required :template, String

              # @!attribute if_
              #   A boolean expression that decides whether the step runs. It can read the data of
              #   earlier steps through their `ref`. Leave it out to always run the step.
              #
              #   @return [String, nil]
              optional :if_, String, api_name: :if, nil?: true

              # @!attribute ref
              #   A name for this step, so later steps can read its data.
              #
              #   @return [String, nil]
              optional :ref, String, nil?: true

              # @!method initialize(action:, template:, if_: nil, ref: nil)
              #   Some parameter documentations has been truncated, see
              #   {Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep}
              #   for more details.
              #
              #   @param action [Symbol, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action]
              #
              #   @param template [String]
              #
              #   @param if_ [String, nil] A boolean expression that decides whether the step runs. It can read the data of
              #
              #   @param ref [String, nil] A name for this step, so later steps can read its data.

              # @see Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep#action
              module Action
                extend Courier::Internal::Type::Enum

                INVOKE = :invoke

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @!method self.variants
            #   @return [Array(Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep, Courier::Models::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep)]
          end
        end
      end
    end
  end
end
