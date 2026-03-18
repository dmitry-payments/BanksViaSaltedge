# frozen_string_literal: true

require 'logger'

module BanksViaSaltedge
  module Common
    class AbstractProcessor
      attr_reader :request

      def initialize(request, logger: Logger.new($stdout))
        @request = request
        @logger = logger
      end

      def process
        raise NotImplementedError, "#{self.class.name} must implement #process"
      end

      protected

      def validate_gate_request!
        amount = request[:amount]
        currency = request[:currency]
        card_token = request[:card_token]

        unless amount.is_a?(Integer)
          error = ArgumentError.new('amount must be an Integer')
          log_exception(error)
          raise error
        end

        if !currency.is_a?(String) || currency.strip.empty?
          error = ArgumentError.new('currency must be a non-empty String')
          log_exception(error)
          raise error
        end

        if !card_token.is_a?(String) || card_token.strip.empty?
          error = ArgumentError.new('card_token must be a non-empty String')
          log_exception(error)
          raise error
        end
      end

      def log_exception(error)
        @logger.error(
          {
            message: error.message,
            error_class: error.class.name,
            processor: self.class.name,
            request: request
          }
        )
      end
    end
  end
end