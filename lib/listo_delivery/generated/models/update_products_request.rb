# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.59.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # The changes to make, 1 to 500.
    class UpdateProductsRequest < Model
      TYPES = {
        "updates" => ["array", ["model", "UpdateProductItem"]]
      }.freeze

      # @return [Array<Models::UpdateProductItem>]
      def updates
        read("updates")
      end
    end
  end
end
