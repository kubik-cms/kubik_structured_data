# frozen_string_literal: true

module KubikStructuredData
  module Helper
    def kubik_structured_data_enabled?
      return Kubik::Features.structured_data_enabled? if defined?(Kubik::Features)

      true
    end

    def kubik_structured_data_graph(record: nil, settings: nil, host: nil, fragments: [])
      unless kubik_structured_data_enabled?
        return "".html_safe
      end

      settings ||= structured_data_settings_for_helper
      host ||= request.base_url
      record ||= @kubik_structured_data_subject
      KubikStructuredData::GraphBuilder.render(
        host: host,
        settings: settings,
        record: record,
        fragments: fragments
      ).html_safe
    end

    def structured_data_settings_for_helper
      if defined?(@kubik_settings) && @kubik_settings.present?
        return @kubik_settings.with_indifferent_access
      end

      organization = {
        name: get_setting(:schema_organization_name).presence || get_setting(:site_title),
        logo: get_setting(:schema_organization_logo_url),
        url: respond_to?(:safe_root_url) ? safe_root_url : request.base_url
      }.compact

      {
        site_title: get_setting(:site_title),
        site_name: get_setting(:schema_site_name).presence || get_setting(:site_title),
        schema_organization: organization
      }.with_indifferent_access
    end
  end
end
