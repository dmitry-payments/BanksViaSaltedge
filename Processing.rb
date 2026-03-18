# frozen_string_literal: true

require_relative 'Purchase/Processor'

module BanksViaSaltedge
  class Processing
    def self.inherited(_subclass)
      raise TypeError, "#{name} is a final class and cannot be inherited from"
    end

    def purchase(request)
      Purchase::Processor.new(request).process
    end

    def check_status(_request)
      raise NotImplementedError, 'check_status is not implemented yet'
    end

    def payout(_request)
      raise NotImplementedError, 'payout is not implemented yet'
    end

    def refund(_request)
      raise NotImplementedError, 'refund is not implemented yet'
    end

    def get_banks(_request)
      raise NotImplementedError, 'get_banks is not implemented yet'
    end
  end
end