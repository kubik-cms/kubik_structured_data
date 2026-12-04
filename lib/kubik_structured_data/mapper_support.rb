# frozen_string_literal: true

module KubikStructuredData
  # Shared field mapping helpers for host-configurable WYSIWYG and media.
  module MapperSupport
    module_function

    def image_urls(record)
      callback = KubikStructuredData.configuration.image_urls_for
      return [] unless callback

      Array(callback.call(record)).compact
    end

    def plain_text(record, *fields)
      callback = KubikStructuredData.configuration.plain_text_for
      fields.each do |field|
        value = record.public_send(field) if record.respond_to?(field)
        next if value.blank?

        text =
          if callback
            callback.call(record, field, value)
          else
            strip_html(value.to_s)
          end
        return text.squish if text.present?
      end
      nil
    end

    def postal_address(record, country: nil, region: nil)
      country ||= KubikStructuredData.configuration.default_address_country
      region ||= KubikStructuredData.configuration.default_address_region
      line_1 = record.try(:address_line_1)
      line_2 = record.try(:address_line_2)
      town = record.try(:town)
      post_code = record.try(:post_code)
      return nil if [line_1, line_2, town, post_code].all?(&:blank?)

      SchemaDotOrg::PostalAddress.new(
        streetAddress: [line_1, line_2].compact.reject(&:blank?).join(", ").presence,
        addressLocality: town.presence,
        postalCode: post_code.presence,
        addressCountry: country.presence,
        addressRegion: region.presence
      )
    end

    def geo_coordinates(record)
      coords =
        if record.respond_to?(:coordinates)
          record.coordinates
        elsif record.try(:latitude).present? && record.try(:longitude).present?
          { lat: record.latitude.to_f, lon: record.longitude.to_f }
        end
      return nil if coords.blank? || coords[:lat].blank? || coords[:lon].blank?

      KubikStructuredData::Types::GeoCoordinates.new(
        latitude: coords[:lat].to_f,
        longitude: coords[:lon].to_f
      )
    end

    def strip_html(html)
      return "" if html.blank?

      if defined?(ActionController) && ActionController::Base.helpers.respond_to?(:strip_tags)
        ActionController::Base.helpers.strip_tags(html.to_s)
      else
        html.to_s.gsub(/<[^>]*>/, " ")
      end
    end
  end
end