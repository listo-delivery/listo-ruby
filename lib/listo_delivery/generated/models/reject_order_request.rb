# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.59.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # Why the order is turned down.
    class RejectOrderRequest < Model
      TYPES = {
        "reason" => nil,
        "note" => nil,
        "out_of_stock_lines" => ["array", nil]
      }.freeze

      # The reason, one the restaurant can pick on its screen.
      # One of: "out_of_stock", "saturated", "closed", "other".
      # @return [String]
      def reason
        read("reason")
      end

      # The restaurant's own words, which the customer reads.
      # @return [String, nil]
      def note
        read("note")
      end

      # The `id` of each line that ran out, as read on the order's `lines`.
      # @return [Array<String>, nil]
      def out_of_stock_lines
        read("out_of_stock_lines")
      end
    end
  end
end
