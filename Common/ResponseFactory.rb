# frozen_string_literal: true

module BanksViaSaltedge
  module Common
    class ResponseFactory
      attr_reader :request

      def initialize(request)
        @request = request
      end

      def success(_response = nil)
        'success'
      end

      def redirect_default(_response = nil)
        'redirect_default'
      end

      def decline_default(_response = nil)
        'decline_default'
      end

      def decline_malformed(_error_message = nil)
        'decline_malformed'
      end

      def decline_network_error(_error_message = nil)
        'decline_network_error'
      end
    end
  end
end