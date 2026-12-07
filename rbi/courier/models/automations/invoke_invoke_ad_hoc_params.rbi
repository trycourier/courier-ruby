# typed: strong

module Courier
  module Models
    module Automations
      class InvokeInvokeAdHocParams < Courier::Internal::Type::BaseModel
        extend Courier::Internal::Type::RequestParameters::Converter
        include Courier::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Courier::Automations::InvokeInvokeAdHocParams,
              Courier::Internal::AnyHash
            )
          end

        sig do
          returns(Courier::Automations::InvokeInvokeAdHocParams::Automation)
        end
        attr_reader :automation

        sig do
          params(
            automation:
              Courier::Automations::InvokeInvokeAdHocParams::Automation::OrHash
          ).void
        end
        attr_writer :automation

        sig { returns(T.nilable(String)) }
        attr_accessor :brand

        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :data

        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_accessor :profile

        sig { returns(T.nilable(String)) }
        attr_accessor :recipient

        sig { returns(T.nilable(String)) }
        attr_accessor :template

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig { returns(T.nilable(String)) }
        attr_reader :x_idempotency_expiration

        sig { params(x_idempotency_expiration: String).void }
        attr_writer :x_idempotency_expiration

        sig do
          params(
            automation:
              Courier::Automations::InvokeInvokeAdHocParams::Automation::OrHash,
            brand: T.nilable(String),
            data: T.nilable(T::Hash[Symbol, T.anything]),
            profile: T.nilable(T::Hash[Symbol, T.anything]),
            recipient: T.nilable(String),
            template: T.nilable(String),
            idempotency_key: String,
            x_idempotency_expiration: String,
            request_options: Courier::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          automation:,
          brand: nil,
          data: nil,
          profile: nil,
          recipient: nil,
          template: nil,
          idempotency_key: nil,
          x_idempotency_expiration: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              automation:
                Courier::Automations::InvokeInvokeAdHocParams::Automation,
              brand: T.nilable(String),
              data: T.nilable(T::Hash[Symbol, T.anything]),
              profile: T.nilable(T::Hash[Symbol, T.anything]),
              recipient: T.nilable(String),
              template: T.nilable(String),
              idempotency_key: String,
              x_idempotency_expiration: String,
              request_options: Courier::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Automation < Courier::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Courier::Automations::InvokeInvokeAdHocParams::Automation,
                Courier::Internal::AnyHash
              )
            end

          sig do
            returns(
              T::Array[
                T.any(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep
                )
              ]
            )
          end
          attr_accessor :steps

          sig { returns(T.nilable(String)) }
          attr_accessor :cancelation_token

          sig do
            params(
              steps:
                T::Array[
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::OrHash,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::OrHash
                  )
                ],
              cancelation_token: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(steps:, cancelation_token: nil)
          end

          sig do
            override.returns(
              {
                steps:
                  T::Array[
                    T.any(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep
                    )
                  ],
                cancelation_token: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          module Step
            extend Courier::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep,
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep
                )
              end

            class AutomationDelayStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(T.nilable(String)) }
              attr_accessor :duration

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig { returns(T.nilable(String)) }
              attr_accessor :until_

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action::OrSymbol,
                  duration: T.nilable(String),
                  if_: T.nilable(String),
                  ref: T.nilable(String),
                  until_: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                duration: nil,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                # A name for this step, so later steps can read its data.
                ref: nil,
                until_: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action::OrSymbol,
                    duration: T.nilable(String),
                    if_: T.nilable(String),
                    ref: T.nilable(String),
                    until_: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DELAY =
                  T.let(
                    :delay,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationDelayStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AutomationSendStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(T.nilable(String)) }
              attr_accessor :brand

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              # an ISO 8601 date string.
              sig { returns(T.nilable(String)) }
              attr_accessor :idempotency_expiry

              # An idempotency key for the send this step makes, so the step sends at most once
              # for the key.
              sig { returns(T.nilable(String)) }
              attr_accessor :idempotency_key

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              # An object merged into the request Courier sends to the provider, to override
              # properties or to use provider features Courier doesn't support natively.
              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :override

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :profile

              sig { returns(T.nilable(String)) }
              attr_accessor :recipient

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig { returns(T.nilable(String)) }
              attr_accessor :template

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action::OrSymbol,
                  brand: T.nilable(String),
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  idempotency_expiry: T.nilable(String),
                  idempotency_key: T.nilable(String),
                  if_: T.nilable(String),
                  override: T.nilable(T::Hash[Symbol, T.anything]),
                  profile: T.nilable(T::Hash[Symbol, T.anything]),
                  recipient: T.nilable(String),
                  ref: T.nilable(String),
                  template: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                brand: nil,
                data: nil,
                # When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
                # an ISO 8601 date string.
                idempotency_expiry: nil,
                # An idempotency key for the send this step makes, so the step sends at most once
                # for the key.
                idempotency_key: nil,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                # An object merged into the request Courier sends to the provider, to override
                # properties or to use provider features Courier doesn't support natively.
                override: nil,
                profile: nil,
                recipient: nil,
                # A name for this step, so later steps can read its data.
                ref: nil,
                template: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action::OrSymbol,
                    brand: T.nilable(String),
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    idempotency_expiry: T.nilable(String),
                    idempotency_key: T.nilable(String),
                    if_: T.nilable(String),
                    override: T.nilable(T::Hash[Symbol, T.anything]),
                    profile: T.nilable(T::Hash[Symbol, T.anything]),
                    recipient: T.nilable(String),
                    ref: T.nilable(String),
                    template: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SEND =
                  T.let(
                    :send,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AutomationSendListStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(String) }
              attr_accessor :list

              sig { returns(T.nilable(String)) }
              attr_accessor :brand

              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :data

              # Fetches data from a webhook for each subscriber before the send.
              sig do
                returns(
                  T.nilable(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource
                  )
                )
              end
              attr_reader :data_source

              sig do
                params(
                  data_source:
                    T.nilable(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::OrHash
                    )
                ).void
              end
              attr_writer :data_source

              # When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
              # an ISO 8601 date string.
              sig { returns(T.nilable(String)) }
              attr_accessor :idempotency_expiry

              # An idempotency key for the send this step makes, so the step sends at most once
              # for the key.
              sig { returns(T.nilable(String)) }
              attr_accessor :idempotency_key

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              # An object merged into the request Courier sends to the provider, to override
              # properties or to use provider features Courier doesn't support natively.
              sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
              attr_accessor :override

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              # A boolean expression that skips the send when it is true.
              sig { returns(T.nilable(String)) }
              attr_accessor :skip_condition

              # The notification template to send to each subscriber. Leave it out to use the
              # `template` set on the automation invoke request.
              sig { returns(T.nilable(String)) }
              attr_accessor :template

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action::OrSymbol,
                  list: String,
                  brand: T.nilable(String),
                  data: T.nilable(T::Hash[Symbol, T.anything]),
                  data_source:
                    T.nilable(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::OrHash
                    ),
                  idempotency_expiry: T.nilable(String),
                  idempotency_key: T.nilable(String),
                  if_: T.nilable(String),
                  override: T.nilable(T::Hash[Symbol, T.anything]),
                  ref: T.nilable(String),
                  skip_condition: T.nilable(String),
                  template: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                list:,
                brand: nil,
                data: nil,
                # Fetches data from a webhook for each subscriber before the send.
                data_source: nil,
                # When the step's idempotency key expires, as a Unix epoch timestamp in seconds or
                # an ISO 8601 date string.
                idempotency_expiry: nil,
                # An idempotency key for the send this step makes, so the step sends at most once
                # for the key.
                idempotency_key: nil,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                # An object merged into the request Courier sends to the provider, to override
                # properties or to use provider features Courier doesn't support natively.
                override: nil,
                # A name for this step, so later steps can read its data.
                ref: nil,
                # A boolean expression that skips the send when it is true.
                skip_condition: nil,
                # The notification template to send to each subscriber. Leave it out to use the
                # `template` set on the automation invoke request.
                template: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action::OrSymbol,
                    list: String,
                    brand: T.nilable(String),
                    data: T.nilable(T::Hash[Symbol, T.anything]),
                    data_source:
                      T.nilable(
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource
                      ),
                    idempotency_expiry: T.nilable(String),
                    idempotency_key: T.nilable(String),
                    if_: T.nilable(String),
                    override: T.nilable(T::Hash[Symbol, T.anything]),
                    ref: T.nilable(String),
                    skip_condition: T.nilable(String),
                    template: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SEND_LIST =
                  T.let(
                    :"send-list",
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class DataSource < Courier::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource,
                      Courier::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::OrSymbol
                  )
                end
                attr_accessor :merge_strategy

                sig do
                  returns(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook
                  )
                end
                attr_reader :webhook

                sig do
                  params(
                    webhook:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::OrHash
                  ).void
                end
                attr_writer :webhook

                # Fetches data from a webhook for each subscriber before the send.
                sig do
                  params(
                    merge_strategy:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::OrSymbol,
                    webhook:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::OrHash
                  ).returns(T.attached_class)
                end
                def self.new(merge_strategy:, webhook:)
                end

                sig do
                  override.returns(
                    {
                      merge_strategy:
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::OrSymbol,
                      webhook:
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook
                    }
                  )
                end
                def to_hash
                end

                module MergeStrategy
                  extend Courier::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  REPLACE =
                    T.let(
                      :replace,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::TaggedSymbol
                    )
                  OVERWRITE =
                    T.let(
                      :overwrite,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::TaggedSymbol
                    )
                  SOFT_MERGE =
                    T.let(
                      :"soft-merge",
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::TaggedSymbol
                    )
                  NONE =
                    T.let(
                      :none,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::MergeStrategy::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end

                class Webhook < Courier::Internal::Type::BaseModel
                  OrHash =
                    T.type_alias do
                      T.any(
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook,
                        Courier::Internal::AnyHash
                      )
                    end

                  sig do
                    returns(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::OrSymbol
                    )
                  end
                  attr_accessor :method_

                  sig { returns(String) }
                  attr_accessor :url

                  sig { returns(T.nilable(String)) }
                  attr_accessor :body

                  sig { returns(T.nilable(T::Hash[Symbol, String])) }
                  attr_accessor :headers

                  sig do
                    params(
                      method_:
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::OrSymbol,
                      url: String,
                      body: T.nilable(String),
                      headers: T.nilable(T::Hash[Symbol, String])
                    ).returns(T.attached_class)
                  end
                  def self.new(method_:, url:, body: nil, headers: nil)
                  end

                  sig do
                    override.returns(
                      {
                        method_:
                          Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::OrSymbol,
                        url: String,
                        body: T.nilable(String),
                        headers: T.nilable(T::Hash[Symbol, String])
                      }
                    )
                  end
                  def to_hash
                  end

                  module Method
                    extend Courier::Internal::Type::Enum

                    TaggedSymbol =
                      T.type_alias do
                        T.all(
                          Symbol,
                          Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method
                        )
                      end
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    GET =
                      T.let(
                        :GET,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                      )
                    POST =
                      T.let(
                        :POST,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                      )
                    PUT =
                      T.let(
                        :PUT,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                      )
                    PATCH =
                      T.let(
                        :PATCH,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                      )
                    DELETE =
                      T.let(
                        :DELETE,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                      )

                    sig do
                      override.returns(
                        T::Array[
                          Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationSendListStep::DataSource::Webhook::Method::TaggedSymbol
                        ]
                      )
                    end
                    def self.values
                    end
                  end
                end
              end
            end

            class AutomationUpdateProfileStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(T::Hash[Symbol, T.anything]) }
              attr_accessor :profile

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              sig do
                returns(
                  T.nilable(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::OrSymbol
                  )
                )
              end
              attr_accessor :merge

              sig { returns(T.nilable(String)) }
              attr_accessor :recipient_id

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action::OrSymbol,
                  profile: T::Hash[Symbol, T.anything],
                  if_: T.nilable(String),
                  merge:
                    T.nilable(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::OrSymbol
                    ),
                  recipient_id: T.nilable(String),
                  ref: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                profile:,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                merge: nil,
                recipient_id: nil,
                # A name for this step, so later steps can read its data.
                ref: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action::OrSymbol,
                    profile: T::Hash[Symbol, T.anything],
                    if_: T.nilable(String),
                    merge:
                      T.nilable(
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::OrSymbol
                      ),
                    recipient_id: T.nilable(String),
                    ref: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                UPDATE_PROFILE =
                  T.let(
                    :"update-profile",
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module Merge
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                NONE =
                  T.let(
                    :none,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::TaggedSymbol
                  )
                OVERWRITE =
                  T.let(
                    :overwrite,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::TaggedSymbol
                  )
                SOFT_MERGE =
                  T.let(
                    :"soft-merge",
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::TaggedSymbol
                  )
                REPLACE =
                  T.let(
                    :replace,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationUpdateProfileStep::Merge::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AutomationCancelStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(String) }
              attr_accessor :cancelation_token

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action::OrSymbol,
                  cancelation_token: String,
                  if_: T.nilable(String),
                  ref: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                cancelation_token:,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                # A name for this step, so later steps can read its data.
                ref: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action::OrSymbol,
                    cancelation_token: String,
                    if_: T.nilable(String),
                    ref: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                CANCEL =
                  T.let(
                    :cancel,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationCancelStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AutomationFetchDataStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook
                )
              end
              attr_reader :webhook

              sig do
                params(
                  webhook:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::OrHash
                ).void
              end
              attr_writer :webhook

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              sig do
                returns(
                  T.nilable(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::OrSymbol
                  )
                )
              end
              attr_accessor :merge_strategy

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action::OrSymbol,
                  webhook:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::OrHash,
                  if_: T.nilable(String),
                  merge_strategy:
                    T.nilable(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::OrSymbol
                    ),
                  ref: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                webhook:,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                merge_strategy: nil,
                # A name for this step, so later steps can read its data.
                ref: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action::OrSymbol,
                    webhook:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook,
                    if_: T.nilable(String),
                    merge_strategy:
                      T.nilable(
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::OrSymbol
                      ),
                    ref: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                FETCH_DATA =
                  T.let(
                    :"fetch-data",
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              class Webhook < Courier::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook,
                      Courier::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::OrSymbol
                  )
                end
                attr_accessor :method_

                sig { returns(String) }
                attr_accessor :url

                sig { returns(T.nilable(String)) }
                attr_accessor :body

                sig { returns(T.nilable(T::Hash[Symbol, String])) }
                attr_accessor :headers

                sig do
                  params(
                    method_:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::OrSymbol,
                    url: String,
                    body: T.nilable(String),
                    headers: T.nilable(T::Hash[Symbol, String])
                  ).returns(T.attached_class)
                end
                def self.new(method_:, url:, body: nil, headers: nil)
                end

                sig do
                  override.returns(
                    {
                      method_:
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::OrSymbol,
                      url: String,
                      body: T.nilable(String),
                      headers: T.nilable(T::Hash[Symbol, String])
                    }
                  )
                end
                def to_hash
                end

                module Method
                  extend Courier::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  GET =
                    T.let(
                      :GET,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                    )
                  POST =
                    T.let(
                      :POST,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                    )
                  PUT =
                    T.let(
                      :PUT,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                    )
                  PATCH =
                    T.let(
                      :PATCH,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                    )
                  DELETE =
                    T.let(
                      :DELETE,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::Webhook::Method::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              module MergeStrategy
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                REPLACE =
                  T.let(
                    :replace,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::TaggedSymbol
                  )
                OVERWRITE =
                  T.let(
                    :overwrite,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::TaggedSymbol
                  )
                SOFT_MERGE =
                  T.let(
                    :"soft-merge",
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationFetchDataStep::MergeStrategy::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class AutomationInvokeStep < Courier::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep,
                    Courier::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action::OrSymbol
                )
              end
              attr_accessor :action

              sig { returns(String) }
              attr_accessor :template

              # A boolean expression that decides whether the step runs. It can read the data of
              # earlier steps through their `ref`. Leave it out to always run the step.
              sig { returns(T.nilable(String)) }
              attr_accessor :if_

              # A name for this step, so later steps can read its data.
              sig { returns(T.nilable(String)) }
              attr_accessor :ref

              sig do
                params(
                  action:
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action::OrSymbol,
                  template: String,
                  if_: T.nilable(String),
                  ref: T.nilable(String)
                ).returns(T.attached_class)
              end
              def self.new(
                action:,
                template:,
                # A boolean expression that decides whether the step runs. It can read the data of
                # earlier steps through their `ref`. Leave it out to always run the step.
                if_: nil,
                # A name for this step, so later steps can read its data.
                ref: nil
              )
              end

              sig do
                override.returns(
                  {
                    action:
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action::OrSymbol,
                    template: String,
                    if_: T.nilable(String),
                    ref: T.nilable(String)
                  }
                )
              end
              def to_hash
              end

              module Action
                extend Courier::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INVOKE =
                  T.let(
                    :invoke,
                    Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::AutomationInvokeStep::Action::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            sig do
              override.returns(
                T::Array[
                  Courier::Automations::InvokeInvokeAdHocParams::Automation::Step::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end
      end
    end
  end
end
