# frozen_string_literal: true

require_relative '../Common/AbstractProcessor'
require_relative '../Common/ResponseFactory'
require_relative '../Common/Exception/MalformedResponseException'
require_relative '../Common/Exception/BadHttpResponseException'
require_relative 'Request'
require_relative 'Response'

module BanksViaSaltedge
  module Purchase
    class Processor < Common::AbstractProcessor
      def process
        response_factory = Common::ResponseFactory.new(request)

        begin
          validate_gate_request!

          payment_request = Request.new(request)
          response = Response.new(payment_request.send)
          response.validate
        rescue Common::Exception::MalformedResponseException => e
          log_exception(e)
          return response_factory.decline_malformed(e.message)
        rescue Common::Exception::BadHttpResponseException => e
          log_exception(e)
          return response_factory.decline_network_error(e.message)
        rescue StandardError => e
          log_exception(e)
          return response_factory.decline_network_error(e.message)
        end

        return response_factory.decline_default(response) if response.error_response?

        if response.status == Response::STATUS_APPROVED
          return response_factory.success(response)
        end

        if response.status == Response::STATUS_THREEDS_REQUIRED
          add_checker_event(response.payment_id)
          return response_factory.redirect_default(response)
        end

        response_factory.decline_default(response)
      end

      private

      def add_checker_event(_payment_id)
      end
    end
  end
end