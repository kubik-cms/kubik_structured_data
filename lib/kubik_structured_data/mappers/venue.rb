# frozen_string_literal: true

module KubikStructuredData
  module Mappers
    class Venue < Base
      VENUE_TYPE_CLASSES = {
        "bar" => Types::BarOrPub,
        "shop" => Types::Store,
        "hotel" => Types::LodgingBusiness
      }.freeze

      SUBTYPE_TYPE_CLASSES = {
        "campsite" => Types::Campground,
        "motorhome" => Types::LodgingBusiness
      }.freeze

      def build
        type_class.new(venue_attributes)
      end

      private

      def type_class
        subtype = @record.try(:subtype).presence
        if subtype
          return SUBTYPE_TYPE_CLASSES.fetch(subtype.to_s, Types::TouristAttraction)
        end

        VENUE_TYPE_CLASSES.fetch(@record.venue_type.to_s, Types::TouristAttraction)
      end

      def venue_attributes
        images = KubikStructuredData::MapperSupport.image_urls(@record)
        attrs = {
          name: @record.name,
          url: @record.try(:website_url).presence || url,
          description: description_for_venue,
          address: KubikStructuredData::MapperSupport.postal_address(@record),
          geo: KubikStructuredData::MapperSupport.geo_coordinates(@record)
        }
        attrs[:image] = images if images.any?
        attrs[:aggregate_rating] = aggregate_rating if aggregate_rating
        attrs[:price_range] = price_range if price_range
        attrs.compact
      end

      def description_for_venue
        KubikStructuredData::MapperSupport.plain_text(@record, :intro, :description) || meta&.meta_description
      end

      def aggregate_rating
        rating = @record.try(:rating)
        return nil if rating.blank? || rating.to_i <= 0

        KubikStructuredData::Types::AggregateRating.new(
          rating_value: rating.to_s,
          best_rating: "5"
        )
      end

      def price_range
        pricing = @record.try(:pricing)
        return nil if pricing.blank? || pricing.to_i <= 0

        "£" * pricing.to_i
      end
    end
  end
end