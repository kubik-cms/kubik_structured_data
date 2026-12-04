# frozen_string_literal: true

module KubikStructuredData
  module Types
    class LocalBusiness < SchemaDotOrg::SchemaType
      validated_attr :name, type: String
      validated_attr :url, type: String, allow_nil: true
      validated_attr :description, type: String, allow_nil: true
      validated_attr :address, type: SchemaDotOrg::PostalAddress, allow_nil: true
      validated_attr :geo, type: GeoCoordinates, allow_nil: true
      validated_attr :image, type: union(String, [String]), allow_nil: true
      validated_attr :aggregate_rating, type: AggregateRating, allow_nil: true
      validated_attr :price_range, type: String, allow_nil: true
    end

    class BarOrPub < LocalBusiness; end
    class Store < LocalBusiness; end
    class LodgingBusiness < LocalBusiness; end
    class TouristAttraction < LocalBusiness; end
  end
end