# frozen_string_literal: true

module KubikStructuredData
  module Fragments
    module BreadcrumbList
      module_function

      def from_items(items)
        links = Array(items).filter_map do |item|
          item = item.with_indifferent_access
          name = item[:name].to_s.strip
          next if name.blank?

          { name: name, url: item[:url].presence }
        end
        return nil if links.empty?

        list = SchemaDotOrg.make_breadcrumbs(links)
        JSON.parse(list.to_json(as_root: true))
      end
    end
  end
end