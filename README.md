# BanksViaSaltedge test task

## What is implemented

A simplified payment provider integration was implemented with architecture split into separate classes:

- `Processing` — entry point
- `Purchase::Processor` — main orchestration logic
- `Common::AbstractProcessor` — base processor with input request validation
- `Common::AbstractRequest` — base HTTP request
- `Purchase::Request` — builds provider request
- `Common::AbstractResponse` — base HTTP response parsing
- `Purchase::Response` — validates provider business response fields
- `Common::ResponseFactory` — builds the final service response
- `Common::Exception::*` — custom exceptions

---

## Request validation

The following input fields are validated:

- `amount` — required, `Integer`
- `currency` — required, non-empty `String`
- `card_token` — required, non-empty `String`

Validation was moved into `AbstractProcessor` because, within this test task, the request field set is assumed to be fixed.

---

## Processor logic

`Purchase::Processor` works as follows:

1. Validates the input request
2. Creates `ResponseFactory`
3. Creates provider request
4. Sends the request
5. Creates response object
6. Validates provider response
7. Handles the result

### Error handling

- if provider response is malformed or invalid → `decline_malformed`
- if provider HTTP response failed or a network-related error occurred → `decline_network_error`
- if provider returned a business error (`422`, `status=error`) → `decline_default`

### Successful scenarios

- if `status = approved` → `success`
- if `status = threeds_required` → calls `add_checker_event` stub, then returns `redirect_default`

---

## Response logic

Three provider response types are supported:

### 1. Approved
Required fields:

- `status`
- `system_order_ref`
- `amount`
- `currency`

### 2. 3DS required
Required fields:

- `status`
- `system_order_ref`
- `amount`
- `currency`
- `threeds_url`

### 3. Error (HTTP 422)
Required fields:

- `status`
- `reason`

---

## AbstractResponse logic

`AbstractResponse`:

- stores `body`
- stores `status_code`
- parses JSON
- raises `MalformedResponseException` if body is empty or JSON is broken
- handles `422` separately
- raises `BadHttpResponseException` for all other HTTP errors (`>= 400`, except `422`)

---

## What was intentionally simplified

Compared to a production-ready implementation, the following parts were intentionally simplified:

- `psCustomerId` logic was removed
- `CreateCustomerProcessor` logic was removed
- no additional request objects were introduced
- no complex external data / autofillable response objects were implemented
- `ResponseFactory` currently returns simple string values
- `add_checker_event` is left as a stub
- HTTP request logic is minimal because it is expected to be stubbed in tests

---

## What should be added in production

- proper response objects instead of strings
- structured logger
- typed domain errors
- dedicated HTTP client adapter
- retry / timeout policy
- idempotency handling
- request / response correlation id
- full test fixtures for all provider scenarios
- URI validation for `threeds_url`
- more precise separation between network errors and provider business errors

---

## Main idea

The provider should not be trusted.

Because of that, the logic is built to separately handle:

- invalid input
- malformed response
- HTTP errors
- unexpected provider responses
- provider business errors
- successful payment
- 3DS redirect

## Tests

The project includes basic tests for `Purchase::Processor`.

Only the main processor routing scenarios are covered:

- `success_0`
- `redirect_0`
- `decline_0`
- `decline_3`
- `decline_4`

The tests are implemented in a simple way:
- an input request is loaded from a fixture
- the provider HTTP response is mocked
- the response is passed through the `Processor`
- the actual result is compared with the expected 
integration response from a fixture

This verifies that the processor routes each 
provider response into the correct processing branch.

Important: many real-world problems and edge cases 
were not tested here. The project does not cover:
- amount and currency validation
- status polling
- callback handling
- provider business errors
- additional negative scenarios

The goal of this project was to demonstrate the 
architecture of a payment integration microservice 
that can be extended with more business logic or reused 
as a base for other integrations.