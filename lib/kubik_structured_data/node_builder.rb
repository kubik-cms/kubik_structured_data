# frozen_string_literal: true

module KubikStructuredData
  # Builds a schema_dot_org node for a registered ActiveRecord resource.
  class NodeBuilder
    def self.build(record, host:, settings: {})
      profile = KubikStructuredData.registry.profile_for(record)
      return nil unless profile

      host = host.to_s.chomp("/")
      context = SharedContext.new(host: host, settings: settings)
      profile.mapper_class.new(
        record: record,
        host: host,
        context: context,
        resource_key: profile.resource_key
      ).build
    end
  end
end