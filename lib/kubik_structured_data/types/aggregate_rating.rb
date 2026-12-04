# frozen_string_literal: true

module KubikStructuredData
  module Types
    class AggregateRating < SchemaDotOrg::SchemaType
      validated_attr :rating_value, type: String
      validated_attr :best_rating, type: String, allow_nil: true
    end
  end
end