# frozen_string_literal: true

require 'json'
require_relative '../Common/Exception/MalformedResponseException'
require_relative '../Common/Exception/BadHttpResponseException'

module BanksViaSaltedge
  module Common
    class AbstractResponse
      attr_reader :body, :status_code, :data

      def initialize(response)
        @status_code = response.code.to_i
        @body = response.body.to_s

        if body.empty?
          raise Common::Exception::MalformedResponseException, 'Error decoding JSON - response body is empty.'
        end

        begin
          @data = JSON.parse(body)
        rescue JSON::ParserError => e
          raise Common::Exception::MalformedResponseException, e.message
        end

        validate_error_response! if error_response?
        raise Common::Exception::BadHttpResponseException if status_code >= 400 && status_code != 422
      end

      def error_response?
        status_code == 422
      end

      def validate_error_response!
        status = data['status']
        reason = data['reason']

        unless status.is_a?(String) && !status.strip.empty?
          raise Common::Exception::MalformedResponseException, 'status must be a non-empty String'
        end

        unless reason.is_a?(String) && !reason.strip.empty?
          raise Common::Exception::MalformedResponseException, 'reason must be a non-empty String'
        end
      end

      def validate
        raise NotImplementedError, "#{self.class.name} must implement #validate"
      end
    end
  end
end