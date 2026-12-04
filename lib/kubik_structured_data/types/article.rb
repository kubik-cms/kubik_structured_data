# frozen_string_literal: true

module KubikStructuredData
  module Types
    class Article < SchemaDotOrg::SchemaType
      validated_attr :headline, type: String
      validated_attr :description, type: String, allow_nil: true
      validated_attr :url, type: String
      validated_attr :date_published, type: String, allow_nil: true
      validated_attr :date_modified, type: String, allow_nil: true
      validated_attr :author, type: SchemaDotOrg::Person, allow_nil: true
      validated_attr :publisher, type: SchemaDotOrg::Organization, allow_nil: true
      validated_attr :image, type: union(String, [String]), allow_nil: true
      validated_attr :article_section, type: String, allow_nil: true
      validated_attr :main_entity_of_page, type: String, allow_nil: true
    end
  end
end