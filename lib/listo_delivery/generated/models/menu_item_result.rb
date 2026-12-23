# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.65.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # What happened to one item of the call.
    class MenuItemResult < Model
      TYPES = {
        "index" => nil,
        "sku" => nil,
        "id" => nil,
        "status" => nil,
        "error" => ["model", "MenuItemResult::Error"],
        "stock" => nil
      }.freeze

      # The item's place in the list you sent, from 0.
      # @return [Integer]
      def index
        read("index")
      end

      # The item's sku (the dish's, when it was found).
      # @return [String, nil]
      def sku
        read("sku")
      end

      # The dish id (`prd_`).
      # @return [String, nil]
      def id
        read("id")
      end

      # `applied` items are committed.
      # One of: "applied", "refused".
      # @return [String]
      def status
        read("status")
      end

      # Why the item was refused.
      # @return [Models::MenuItemResult::Error, nil]
      def error
        read("error")
      end

      # The count right after THIS item (null when not counted), not after the call: a later item that touches the same dish can change it again.
      # @return [Integer, nil]
      def stock
        read("stock")
      end

      # Why the item was refused.
      class Error < Model
        TYPES = {
          "code" => nil,
          "param" => nil,
          "message" => nil,
          "details" => ["model", "MenuItemResult::Error::Details"]
        }.freeze

        # A stable name for the refusal (`sku_taken`, `stock_changed`, `validation_failed`, ...).
        # @return [String]
        def code
          read("code")
        end

        # The field of the item the refusal is about.
        # @return [String, nil]
        def param
          read("param")
        end

        # A sentence for a person.
        # @return [String]
        def message
          read("message")
        end

        # Facts to branch on, present only on the codes that carry them.
        # @return [Models::MenuItemResult::Error::Details, nil]
        def details
          read("details")
        end

        # Facts to branch on, present only on the codes that carry them.
        class Details < Model
          TYPES = {
            "stock" => nil
          }.freeze

          # The count now, on `stock_changed`, `stock_below_zero` and `stock_not_counted` (`null` when the dish is not counted).
          # @return [Integer, nil]
          def stock
            read("stock")
          end
        end
      end
    end
  end
end
