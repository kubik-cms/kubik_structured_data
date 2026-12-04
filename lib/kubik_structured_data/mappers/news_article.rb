# frozen_string_literal: true

module KubikStructuredData
  module Mappers
    class NewsArticle < Base
      SECTION_LABELS = {
        "news" => "News",
        "podcast" => "Podcast",
        "motm" => "Malt of the Month",
        "blog" => "The Perfect Serve"
      }.freeze

      def build
        schema_type.new(article_attributes)
      end

      private

      def schema_type
        case @record.category.to_s
        when "podcast"
          Types::PodcastEpisode
        when "motm"
          Types::NewsArticle
        else
          Types::Article
        end
      end

      def article_attributes
        images = KubikStructuredData::MapperSupport.image_urls(@record)
        page_url = url
        attrs = {
          headline: @record.title,
          description: @record.try(:summary).presence || meta&.meta_description,
          url: page_url,
          date_published: published_on,
          date_modified: @record.updated_at&.iso8601,
          author: author,
          publisher: @context.organization,
          article_section: SECTION_LABELS[@record.category.to_s],
          main_entity_of_page: page_url
        }
        attrs[:image] = images if images.any?
        attrs.compact
      end

      def published_on
        date = @record.try(:date)
        return date.iso8601 if date.respond_to?(:iso8601)

        @record.try(:date_published)&.iso8601
      end

      def author
        user = @record.try(:admin_user)
        return nil unless user

        name = [user.try(:first_name), user.try(:last_name)].compact.join(" ").presence ||
               user.try(:full_name).presence
        return nil if name.blank?

        SchemaDotOrg::Person.new(name: name)
      end
    end
  end
end