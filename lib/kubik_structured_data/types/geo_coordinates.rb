# frozen_string_literal: true

module KubikStructuredData
  module Types
    class GeoCoordinates < SchemaDotOrg::SchemaType
      validated_attr :latitude, type: Numeric
      validated_attr :longitude, type: Numeric
    end
  end
end