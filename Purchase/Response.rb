# frozen_string_literal: true

require_relative '../Common/AbstractResponse'
require_relative '../Common/Exception/MalformedResponseException'

module BanksViaSaltedge
  module Purchase
    class Response < Common::AbstractResponse
      STATUS_APPROVED = 'approved'
      STATUS_THREEDS_REQUIRED = 'threeds_required'

      def validate
        return if error_response?

        status = data['status']
        system_order_ref = data['system_order_ref']
        amount = data['amount']
        currency = data['currency']

        unless status.is_a?(String) && !status.strip.empty?
          raise Common::Exception::MalformedResponseException, 'status must be a non-empty String'
        end

        unless system_order_ref.is_a?(String) && !system_order_ref.strip.empty?
          raise Common::Exception::MalformedResponseException, 'system_order_ref must be a non-empty String'
        end

        unless amount.is_a?(Integer)
          raise Common::Exception::MalformedResponseException, 'amount must be an Integer'
        end

        unless currency.is_a?(String) && !currency.strip.empty?
          raise Common::Exception::MalformedResponseException, 'currency must be a non-empty String'
        end

        case status
        when STATUS_APPROVED
          true
        when STATUS_THREEDS_REQUIRED
          threeds_url = data['threeds_url']

          unless threeds_url.is_a?(String) && !threeds_url.strip.empty?
            raise Common::Exception::MalformedResponseException, 'threeds_url must be a non-empty String'
          end
        end
      end

      def status
        data['status']
      end

      def payment_id
        data['system_order_ref']
      end
    end
  end
end