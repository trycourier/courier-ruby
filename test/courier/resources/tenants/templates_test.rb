# frozen_string_literal: true

require_relative "../../test_helper"

class Courier::Test::Resources::Tenants::TemplatesTest < Courier::Test::ResourceTest
  def test_retrieve_required_params
    skip("Mock server tests are disabled")

    response = @courier.tenants.templates.retrieve("template_id", tenant_id: "tenant_id")

    assert_pattern do
      response => Courier::BaseTemplateTenantAssociation
    end

    assert_pattern do
      response => {
        id: String,
        created_at: String,
        published_at: String | nil,
        updated_at: String,
        version: String
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @courier.tenants.templates.list("tenant_id")

    assert_pattern do
      response => Courier::Models::Tenants::TemplateListResponse
    end

    assert_pattern do
      response => {
        has_more: Courier::Internal::Type::Boolean,
        type: Courier::Models::Tenants::TemplateListResponse::Type,
        url: String,
        cursor: String | nil,
        items: ^(Courier::Internal::Type::ArrayOf[Courier::Models::Tenants::TemplateListResponse::Item]) | nil,
        next_url: String | nil
      }
    end
  end

  def test_delete_required_params
    skip("Mock server tests are disabled")

    response = @courier.tenants.templates.delete("template_id", tenant_id: "tenant_id")

    assert_pattern do
      response => nil
    end
  end

  def test_publish_required_params
    skip("Mock server tests are disabled")

    response = @courier.tenants.templates.publish("template_id", tenant_id: "tenant_id")

    assert_pattern do
      response => Courier::PostTenantTemplatePublishResponse
    end

    assert_pattern do
      response => {
        id: String,
        published_at: String,
        version: String
      }
    end
  end

  def test_replace_required_params
    skip("Mock server tests are disabled")

    response =
      @courier.tenants.templates.replace(
        "template_id",
        tenant_id: "tenant_id",
        template: {content: {elements: [{type: :channel}], version: "2022-01-01"}}
      )

    assert_pattern do
      response => Courier::PutTenantTemplateResponse
    end

    assert_pattern do
      response => {
        id: String,
        version: String,
        published_at: String | nil
      }
    end
  end
end
