# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.59.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Resources
    # Operations under "categories".
    class Categories
      # @api private
      def initialize(client)
        @client = client
      end

      # List a store's menu sections.
      #
      # GET /v1/stores/{store_id}/categories
      # @param store_id [String]
      # @param query [Hash, nil] query parameters (also accepted as keywords)
      # @return [Models::CategoryList]
      # @raise [ListoDelivery::Error]
      def list_for_store(store_id, query = nil, **fields)
        @client.execute(
          "GET",
          "/v1/stores/#{Util.segment(store_id)}/categories",
          query: Util.query(query, fields),
          model: Models::CategoryList
        )
      end
    end
  end
end
