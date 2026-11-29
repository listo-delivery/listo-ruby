# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.53.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # Optional.
    class RetryDeliveryRequest < Model
      TYPES = {
        "tip_cents" => nil
      }.freeze

      # The courier tip of the new attempt, in centavos, from 0 to 100000.
      # @return [Integer, nil]
      def tip_cents
        read("tip_cents")
      end
    end
  end
end
