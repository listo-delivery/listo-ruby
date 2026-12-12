# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.62.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # One change to a dish.
    class UpdateProductItem < Model
      TYPES = {
        "id" => nil,
        "sku" => nil,
        "price_cents" => nil,
        "sale" => ["model", "UpdateProductItem::Sale"],
        "stock" => nil,
        "expected_stock" => nil,
        "stock_adjustment" => nil,
        "pause" => nil,
        "sold_here" => nil,
        "name" => nil,
        "description" => nil,
        "category" => nil
      }.freeze

      # The dish id (`prd_`).
      # @return [String, nil]
      def id
        read("id")
      end

      # Names the dish when there is no `id`.
      # @return [String, nil]
      def sku
        read("sku")
      end

      # The price in centavos.
      # @return [Integer, nil]
      def price_cents
        read("price_cents")
      end

      # Writes the dish's sale, or removes it with `null`.
      # @return [Models::UpdateProductItem::Sale, nil]
      def sale
        read("sale")
      end

      # Sets the count of units Listo may still sell at this branch.
      # @return [Integer, nil]
      def stock
        read("stock")
      end

      # The count you last read.
      # @return [Integer, nil]
      def expected_stock
        read("expected_stock")
      end

      # Adds this many units to the count (negative subtracts), atomically.
      # @return [Integer, nil]
      def stock_adjustment
        read("stock_adjustment")
      end

      # Pauses the dish at this branch (a pause of yours, `set_by` `api`).
      # One of: "until_tomorrow", "indefinite", nil.
      # @return [String, nil]
      def pause
        read("pause")
      end

      # `false` stops selling the dish at this branch (a menu decision, not a pause); `true` sells it again.
      # @return [Boolean, nil]
      def sold_here
        read("sold_here")
      end

      # The menu's name for the dish, at most 80 characters.
      # @return [String, nil]
      def name
        read("name")
      end

      # The menu's description, at most 300 characters.
      # @return [String, nil]
      def description
        read("description")
      end

      # Moves the dish to this menu section (found by name, created when missing).
      # @return [String, nil]
      def category
        read("category")
      end

      # Writes the dish's sale, or removes it with `null`.
      class Sale < Model
        TYPES = {
          "price_cents" => nil,
          "starts_on" => nil,
          "ends_on" => nil
        }.freeze

        # The sale price in centavos.
        # @return [Integer]
        def price_cents
          read("price_cents")
        end

        # First day, `YYYY-MM-DD`.
        # @return [String]
        def starts_on
          read("starts_on")
        end

        # Last day, inclusive, `YYYY-MM-DD`.
        # @return [String]
        def ends_on
          read("ends_on")
        end
      end
    end
  end
end
