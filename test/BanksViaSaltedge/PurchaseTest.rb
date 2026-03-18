# frozen_string_literal: true

require 'minitest/autorun'
require 'json'
require 'ostruct'

require_relative '../../Processing'
require_relative '../../Purchase/Request'

module BanksViaSaltedge
  class PurchaseTest < Minitest::Test
    def test_purchase_success_0
      request = json_fixture('purchase/integration_request.json', symbolize_names: true)
      provider_response_body = raw_fixture('purchase/success_0/create_payment_response.json')
      expected_response = json_fixture('purchase/success_0/integration_response.json')

      http_response = OpenStruct.new(
        code: '200',
        body: provider_response_body
      )

      request_double = Minitest::Mock.new
      request_double.expect(:send, http_response)

      BanksViaSaltedge::Purchase::Request.stub(:new, request_double) do
        parsed_response = BanksViaSaltedge::Purchase::Response.new(http_response)

        puts "\n=== MOCK HTTP RESPONSE CODE ==="
        puts http_response.code

        puts "\n=== MOCK HTTP RESPONSE BODY ==="
        puts http_response.body

        puts "\n=== PARSED RESPONSE DATA ==="
        pp parsed_response.data

        puts "\n=== PARSED RESPONSE STATUS ==="
        puts parsed_response.status

        puts "\n=== EXPECTED PROCESSOR RESULT ==="
        pp expected_response['result']

        response = BanksViaSaltedge::Processing.new.purchase(request)

        puts "\n=== ACTUAL PROCESSOR RESULT ==="
        pp response

        assert_equal expected_response['result'], response
      end

      request_double.verify
    end

    def test_purchase_redirect_0
      request = json_fixture('purchase/integration_request.json', symbolize_names: true)
      provider_response_body = raw_fixture('purchase/redirect_0/create_payment_response.json')
      expected_response = json_fixture('purchase/redirect_0/integration_response.json')

      http_response = OpenStruct.new(
        code: '200',
        body: provider_response_body
      )

      request_double = Minitest::Mock.new
      request_double.expect(:send, http_response)

      BanksViaSaltedge::Purchase::Request.stub(:new, request_double) do
        parsed_response = BanksViaSaltedge::Purchase::Response.new(http_response)

        puts "\n=== MOCK HTTP RESPONSE CODE ==="
        puts http_response.code

        puts "\n=== MOCK HTTP RESPONSE BODY ==="
        puts http_response.body

        puts "\n=== PARSED RESPONSE DATA ==="
        pp parsed_response.data

        puts "\n=== PARSED RESPONSE STATUS ==="
        puts parsed_response.status

        puts "\n=== EXPECTED PROCESSOR RESULT ==="
        pp expected_response['result']

        response = BanksViaSaltedge::Processing.new.purchase(request)

        puts "\n=== ACTUAL PROCESSOR RESULT ==="
        pp response

        assert_equal expected_response['result'], response
      end

      request_double.verify
    end

    def test_purchase_decline_0
      request = json_fixture('purchase/integration_request.json', symbolize_names: true)
      provider_response_body = raw_fixture('purchase/decline_0/create_payment_response.json')
      expected_response = json_fixture('purchase/decline_0/integration_response.json')

      http_response = OpenStruct.new(
        code: '200',
        body: provider_response_body
      )

      request_double = Minitest::Mock.new
      request_double.expect(:send, http_response)

      BanksViaSaltedge::Purchase::Request.stub(:new, request_double) do
        parsed_response = BanksViaSaltedge::Purchase::Response.new(http_response)

        puts "\n=== MOCK HTTP RESPONSE CODE ==="
        puts http_response.code

        puts "\n=== MOCK HTTP RESPONSE BODY ==="
        puts http_response.body

        puts "\n=== PARSED RESPONSE DATA ==="
        pp parsed_response.data

        puts "\n=== PARSED RESPONSE STATUS ==="
        puts parsed_response.status

        puts "\n=== EXPECTED PROCESSOR RESULT ==="
        pp expected_response['result']

        response = BanksViaSaltedge::Processing.new.purchase(request)

        puts "\n=== ACTUAL PROCESSOR RESULT ==="
        pp response

        assert_equal expected_response['result'], response
      end

      request_double.verify
    end

    def test_purchase_decline_3
      request = json_fixture('purchase/integration_request.json', symbolize_names: true)
      provider_response_body = raw_fixture('purchase/decline_3/create_payment_response.json')
      expected_response = json_fixture('purchase/decline_3/integration_response.json')

      http_response = OpenStruct.new(
        code: '200',
        body: provider_response_body
      )

      request_double = Minitest::Mock.new
      request_double.expect(:send, http_response)

      BanksViaSaltedge::Purchase::Request.stub(:new, request_double) do
        puts "\n=== MOCK HTTP RESPONSE CODE ==="
        puts http_response.code

        puts "\n=== MOCK HTTP RESPONSE BODY ==="
        puts http_response.body

        response = BanksViaSaltedge::Processing.new.purchase(request)

        puts "\n=== EXPECTED PROCESSOR RESULT ==="
        pp expected_response['result']

        puts "\n=== ACTUAL PROCESSOR RESULT ==="
        pp response

        assert_equal expected_response['result'], response
      end

      request_double.verify
    end

    def test_purchase_decline_4
      request = json_fixture('purchase/integration_request.json', symbolize_names: true)
      expected_response = json_fixture('purchase/decline_4/integration_response.json')

      request_double = Minitest::Mock.new
      request_double.expect(:send, nil) do
        raise Common::Exception::BadHttpResponseException, 'bad http response'
      end

      BanksViaSaltedge::Purchase::Request.stub(:new, request_double) do
        puts "\n=== MOCK REQUEST SEND ==="
        puts 'raises StandardError: network error'

        puts "\n=== EXPECTED PROCESSOR RESULT ==="
        pp expected_response['result']

        response = BanksViaSaltedge::Processing.new.purchase(request)

        puts "\n=== ACTUAL PROCESSOR RESULT ==="
        pp response

        assert_equal expected_response['result'], response
      end

      request_double.verify
    end

    private

    def raw_fixture(path)
      File.read(fixture_path(path))
    end

    def json_fixture(path, symbolize_names: false)
      JSON.parse(
        raw_fixture(path),
        symbolize_names: symbolize_names
      )
    end

    def fixture_path(path)
      File.expand_path("../fixtures/#{path}", __dir__)
    end
  end
end