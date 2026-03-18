# frozen_string_literal: true

require_relative '../Common/AbstractRequest'

module BanksViaSaltedge
  module Purchase
      class Request < Common::AbstractRequest
        URL = 'https://api.paymentprovider.com/charges'

        FIELD_AMOUNT = 'amount'
        FIELD_CURRENCY = 'currency'
        FIELD_CARD_TOKEN = 'card_token'

        def initialize(request)
          super(request)
        end

        protected

        def get_data
          {
            FIELD_AMOUNT => request[:amount],
            FIELD_CURRENCY => request[:currency],
            FIELD_CARD_TOKEN => request[:card_token]
          }
        end
      end
  end
end