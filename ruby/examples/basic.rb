# frozen_string_literal: true

# Credentials come from HITECHCLOUD_PDP_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/pdp"

client = HiTechCloudPdp::Client.new
puts "client ready: #{client.transport.base_url}"
