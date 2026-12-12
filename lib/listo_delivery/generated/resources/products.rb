# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.61.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Resources
    # Operations under "products".
    class Products
      # @api private
      def initialize(client)
        @client = client
      end

      # Create dishes.
      #
      # POST /v1/stores/{store_id}/products
      # @param store_id [String]
      # @param body [Hash, nil] request body (also accepted as keywords)
      # @param idempotency_key [String, nil] your own key; a fresh UUID is sent when omitted
      # @return [Models::MenuWriteResult]
      # @raise [ListoDelivery::Error]
      def create_for_store(store_id, body = nil, idempotency_key: nil, **fields)
        @client.execute(
          "POST",
          "/v1/stores/#{Util.segment(store_id)}/products",
          body: Util.body(body, fields, required: "createStoreProducts"),
          idempotent: true,
          idempotency_key: idempotency_key,
          model: Models::MenuWriteResult
        )
      end

      # List a store's dishes.
      #
      # GET /v1/stores/{store_id}/products
      # @param store_id [String]
      # @param query [Hash, nil] query parameters (also accepted as keywords)
      # @return [Models::ProductList]
      # @raise [ListoDelivery::Error]
      def list_for_store(store_id, query = nil, **fields)
        @client.execute(
          "GET",
          "/v1/stores/#{Util.segment(store_id)}/products",
          query: Util.query(query, fields),
          model: Models::ProductList
        )
      end

      # Change dishes and stock.
      #
      # POST /v1/stores/{store_id}/product_updates
      # @param store_id [String]
      # @param body [Hash, nil] request body (also accepted as keywords)
      # @param idempotency_key [String, nil] your own key; a fresh UUID is sent when omitted
      # @return [Models::MenuWriteResult]
      # @raise [ListoDelivery::Error]
      def update_for_store(store_id, body = nil, idempotency_key: nil, **fields)
        @client.execute(
          "POST",
          "/v1/stores/#{Util.segment(store_id)}/product_updates",
          body: Util.body(body, fields, required: "updateStoreProducts"),
          idempotent: true,
          idempotency_key: idempotency_key,
          model: Models::MenuWriteResult
        )
      end
    end
  end
end
