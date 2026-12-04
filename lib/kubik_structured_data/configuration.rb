# frozen_string_literal: true

module KubikStructuredData
  class Configuration
    attr_reader :registry
    attr_accessor :image_urls_for,
                  :plain_text_for,
                  :default_address_country,
                  :default_address_region

    def initialize
      @registry = Registry.new
      @default_address_country = "GB"
      @default_address_region = nil
    end

    def register(model_name, schema_type:, mapper:, resource_key: nil)
      registry.register(model_name, schema_type: schema_type, mapper: mapper, resource_key: resource_key)
    end
  end
end
