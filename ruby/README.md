# hitechcloud-pdp (Ruby)

Official Ruby SDK for HiTechCloud PDP Suite — Consent API. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-pdp", git: "https://github.com/hitechcloudvn/hitechcloud-pdp-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/pdp"

client = HiTechCloudPdp::Client.new # reads HITECHCLOUD_PDP_URL
```

Errors inherit from `HiTechCloudPdp::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
