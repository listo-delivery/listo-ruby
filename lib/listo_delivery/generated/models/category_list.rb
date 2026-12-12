# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.62.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # One page of menu sections in the menu's own order (lowest `position` first, ties by creation), which is not the newest-first order of the...
    class CategoryList < Model
      TYPES = {
        "data" => ["array", ["model", "Category"]],
        "has_more" => nil,
        "cursor" => nil
      }.freeze

      # @return [Array<Models::Category>]
      def data
        read("data")
      end

      # True when a further page exists.
      # @return [Boolean]
      def has_more
        read("has_more")
      end

      # Pass as `cursor` to read the next page.
      # @return [String, nil]
      def cursor
        read("cursor")
      end
    end
  end
end
