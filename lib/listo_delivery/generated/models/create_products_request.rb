# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.59.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # The dishes to create, 1 to 500.
    class CreateProductsRequest < Model
      TYPES = {
        "products" => ["array", ["model", "CreateProductItem"]]
      }.freeze

      # @return [Array<Models::CreateProductItem>]
      def products
        read("products")
      end
    end
  end
end
