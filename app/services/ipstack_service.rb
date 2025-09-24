# frozen_string_literal: true

require 'net/http'
require 'json'

class IpstackService
    BASE_URL = "http://api.ipstack.com".freeze

    def initialize(api_key = ENV["IPSTACK_API_KEY"])
        @api_key = api_key
    end

    def lookup(ip_or_url)
        uri = URI("#{BASE_URL}/#{ip_or_url}?access_key=#{@api_key}")
        response = Net::HTTP.get_response(uri)

        raise "IPSTACK API error: #{response.code}" unless response.is_a?(Net::HTTPSuccess)

        JSON.parse(response.body)
    rescue => e
        Rails.logger.error("IpstackService failed: #{e.message}")
        nil
    end
end