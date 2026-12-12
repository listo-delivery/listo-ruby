# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.61.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # The answer to a menu write that passed the request-level checks (the key, the store, the owner's permission, a body that is a list of 1 to...
    class MenuWriteResult < Model
      TYPES = {
        "results" => ["array", ["model", "MenuItemResult"]],
        "applied" => nil,
        "refused" => nil
      }.freeze

      # One entry per item, in the order you sent them.
      # @return [Array<Models::MenuItemResult>]
      def results
        read("results")
      end

      # How many items were applied.
      # @return [Integer]
      def applied
        read("applied")
      end

      # How many items were refused.
      # @return [Integer]
      def refused
        read("refused")
      end
    end
  end
end
