# frozen_string_literal: true

require 'net/http'
require 'json'
require 'uri'

module BanksViaSaltedge
  module Common
    class AbstractRequest
      attr_reader :request

      def initialize(request)
        @request = request
      end

      def send
        uri = URI(self.class::URL)
        http_request = Net::HTTP::Post.new(uri)

        http_request['Content-Type'] = 'application/json'
        http_request['Authorization'] = "Bearer #{request[:token] || 'test_token'}"
        http_request.body = JSON.generate(get_data)

        Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https') do |http|
          http.request(http_request)
        end
      end

      protected

      def get_data
        raise NotImplementedError, "#{self.class.name} must implement #get_data"
      end

      def is_financial_risk?
        true
      end
    end
  end
end