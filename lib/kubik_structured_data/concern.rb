# frozen_string_literal: true

module KubikStructuredData
  module Concern
    extend ActiveSupport::Concern

    class_methods do
      def kubik_structured_data(mapper:, resource_key: nil, schema_type: nil)
        mapper_class = mapper.is_a?(Class) ? mapper : mapper.to_s.constantize
        @kubik_structured_data_mapper = mapper_class
        @kubik_structured_data_resource_key = resource_key

        KubikStructuredData.configuration.register(
          name,
          schema_type: schema_type || name,
          mapper: mapper_class,
          resource_key: resource_key
        )
      end

      def kubik_structured_data_mapper
        @kubik_structured_data_mapper
      end

      def kubik_structured_data_resource_key
        @kubik_structured_data_resource_key
      end
    end

    # schema_dot_org object (no @context) for nesting inside other graphs.
    def kubik_structured_data_schema(host:, settings: {})
      KubikStructuredData::NodeBuilder.build(self, host: host, settings: settings)
    end

    # Hash with @context for embedding in combined JSON-LD script blocks.
    def kubik_structured_data_ld_json(host:, settings: {})
      node = kubik_structured_data_schema(host: host, settings: settings)
      return nil unless node

      JSON.parse(node.to_json(as_root: true))
    end

    # Nested hash without @context (e.g. itinerary ListItem.item).
    def kubik_structured_data_struct(host:, settings: {})
      node = kubik_structured_data_schema(host: host, settings: settings)
      node&.to_json_struct
    end
  end
end