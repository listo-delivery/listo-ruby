# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.64.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # A dish as one store's branch sees it.
    class Product < Model
      TYPES = {
        "id" => nil,
        "sku" => nil,
        "name" => nil,
        "description" => nil,
        "price_cents" => nil,
        "current_price_cents" => nil,
        "menu" => ["model", "Product::Menu"],
        "category" => nil,
        "sale" => ["model", "Product::Sale"],
        "stock" => nil,
        "pause" => ["model", "Product::Pause"],
        "sold_here" => nil,
        "price_set_by_option_group" => nil,
        "created_at" => nil
      }.freeze

      # The dish id, `prd_` prefixed.
      # @return [String]
      def id
        read("id")
      end

      # The restaurant's own code for the dish, unique within the restaurant and compared ignoring case.
      # @return [String, nil]
      def sku
        read("sku")
      end

      # The dish's name at this branch.
      # @return [String]
      def name
        read("name")
      end

      # The dish's description at this branch.
      # @return [String, nil]
      def description
        read("description")
      end

      # The regular price at this branch, in centavos, the branch's own price when it has one and the menu's otherwise.
      # @return [Integer, nil]
      def price_cents
        read("price_cents")
      end

      # What a customer pays today at this branch, with a running sale applied.
      # @return [Integer, nil]
      def current_price_cents
        read("current_price_cents")
      end

      # The restaurant's menu values, the same at every branch.
      # @return [Models::Product::Menu]
      def menu
        read("menu")
      end

      # The name of the menu section the dish is filed under.
      # @return [String]
      def category
        read("category")
      end

      # The dish's sale as this branch sees it.
      # @return [Models::Product::Sale, nil]
      def sale
        read("sale")
      end

      # The units Listo may still sell of this dish at this branch.
      # @return [Integer, nil]
      def stock
        read("stock")
      end

      # The dish's live pause at this branch.
      # @return [Models::Product::Pause, nil]
      def pause
        read("pause")
      end

      # False when the branch does not sell the dish ("not sold here").
      # @return [Boolean]
      def sold_here
        read("sold_here")
      end

      # True when the dish's price comes from an option group (its sizes, say).
      # @return [Boolean]
      def price_set_by_option_group
        read("price_set_by_option_group")
      end

      # When the dish was created, in UTC.
      # @return [String]
      def created_at
        read("created_at")
      end

      # The restaurant's menu values, the same at every branch.
      class Menu < Model
        TYPES = {
          "name" => nil,
          "description" => nil,
          "price_cents" => nil
        }.freeze

        # The menu's name for the dish.
        # @return [String]
        def name
          read("name")
        end

        # The menu's description.
        # @return [String, nil]
        def description
          read("description")
        end

        # The menu's price in centavos.
        # @return [Integer, nil]
        def price_cents
          read("price_cents")
        end
      end

      # The dish's sale as this branch sees it.
      class Sale < Model
        TYPES = {
          "price_cents" => nil,
          "starts_on" => nil,
          "ends_on" => nil,
          "state" => nil
        }.freeze

        # The sale price in centavos.
        # @return [Integer, nil]
        def price_cents
          read("price_cents")
        end

        # First day of the sale.
        # @return [String]
        def starts_on
          read("starts_on")
        end

        # Last day of the sale, inclusive.
        # @return [String]
        def ends_on
          read("ends_on")
        end

        # Where the sale is today, on this branch's calendar.
        # One of: "scheduled", "running", "ended".
        # @return [String]
        def state
          read("state")
        end
      end

      # The dish's live pause at this branch.
      class Pause < Model
        TYPES = {
          "mode" => nil,
          "resumes_at" => nil,
          "set_by" => nil
        }.freeze

        # `until_tomorrow` lifts by itself at `resumes_at`; `indefinite` stays until somebody lifts it.
        # One of: "until_tomorrow", "indefinite".
        # @return [String]
        def mode
          read("mode")
        end

        # When an `until_tomorrow` pause lifts.
        # @return [String, nil]
        def resumes_at
          read("resumes_at")
        end

        # `api` for a pause a key of yours set, which `pause: null` lifts.
        # One of: "api", "restaurant".
        # @return [String]
        def set_by
          read("set_by")
        end
      end
    end
  end
end
