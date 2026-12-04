# kubik_structured_data

Schema.org JSON-LD for Kubik CMS via the [`schema_dot_org`](https://github.com/EFForg/schema_dot_org) gem.

## Model API

Register a mapper on an ActiveRecord model:

```ruby
class NewsArticle < ApplicationRecord
  include KubikStructuredData::Concern
  kubik_structured_data mapper: KubikStructuredData::Mappers::NewsArticle
end
```

Build typed nodes in views, checks, or related graphs:

```ruby
article.kubik_structured_data_schema(host: request.base_url, settings: kubik_settings)
article.kubik_structured_data_ld_json(host:, settings:)    # Hash with @context for <script>
article.kubik_structured_data_struct(host:, settings:)      # nested hash without @context
```

Configure host-specific media and WYSIWYG resolution:

```ruby
KubikStructuredData.configure do |config|
  config.image_urls_for = ->(record) { ... }
  config.plain_text_for = ->(record, field, value) { ... }
end
```
