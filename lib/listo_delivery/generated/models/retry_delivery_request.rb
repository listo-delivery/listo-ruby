# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.55.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # Optional.
    class RetryDeliveryRequest < Model
      TYPES = {
        "incentive_cents" => nil
      }.freeze

      # The courier incentive of the new attempt, in centavos, from 0 to 100000.
      # @return [Integer, nil]
      def incentive_cents
        read("incentive_cents")
      end
    end
  end
end
