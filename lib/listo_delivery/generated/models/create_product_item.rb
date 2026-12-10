# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.59.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # One dish to create.
    class CreateProductItem < Model
      TYPES = {
        "sku" => nil,
        "name" => nil,
        "category" => nil,
        "price_cents" => nil,
        "description" => nil,
        "stock" => nil,
        "pause" => nil,
        "sold_here" => nil
      }.freeze

      # The restaurant's own code for the dish.
      # @return [String]
      def sku
        read("sku")
      end

      # The dish's name, at most 80 characters.
      # @return [String]
      def name
        read("name")
      end

      # The menu section, found by its name ignoring accents and case and created at the end of the menu when there is none.
      # @return [String]
      def category
        read("category")
      end

      # The MENU price in centavos, whichever branch the call came through.
      # @return [Integer]
      def price_cents
        read("price_cents")
      end

      # The dish's description, at most 300 characters.
      # @return [String, nil]
      def description
        read("description")
      end

      # Start counting the dish at this branch with this many units.
      # @return [Integer, nil]
      def stock
        read("stock")
      end

      # Start the dish paused at this branch.
      # One of: "until_tomorrow", "indefinite".
      # @return [String, nil]
      def pause
        read("pause")
      end

      # `false` creates the dish but does not sell it at this branch.
      # @return [Boolean, nil]
      def sold_here
        read("sold_here")
      end
    end
  end
end
