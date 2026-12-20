# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.64.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # How the order is accepted.
    class AcceptOrderRequest < Model
      TYPES = {
        "prep_minutes" => nil,
        "ready_time" => nil,
        "four_wheel" => nil,
        "request_dropoff_pincode" => nil
      }.freeze

      # In how many minutes the food is ready, one of the values the restaurant's screen offers for this order (0 is ready now; the usual set is 0,...
      # @return [Integer, nil]
      def prep_minutes
        read("prep_minutes")
      end

      # The time the food is ready instead, `HH:MM` (24 hours) on the store's own clock, on the day the order is for.
      # @return [String, nil]
      def ready_time
        read("ready_time")
      end

      # Send the trip by car where a car is possible.
      # @return [Boolean, nil]
      def four_wheel
        read("four_wheel")
      end

      # `true` makes the courier ask the customer for the delivery code on this order.
      # @return [Boolean, nil]
      def request_dropoff_pincode
        read("request_dropoff_pincode")
      end
    end
  end
end
