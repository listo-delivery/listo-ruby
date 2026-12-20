# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.64.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # A section of the menu.
    class Category < Model
      TYPES = {
        "name" => nil,
        "position" => nil
      }.freeze

      # The section's name.
      # @return [String]
      def name
        read("name")
      end

      # The section's place in the menu, lowest first.
      # @return [Integer]
      def position
        read("position")
      end
    end
  end
end
