# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.58.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Resources
    # Operations under "orders".
    class Orders
      # @api private
      def initialize(client)
        @client = client
      end

      # Accept an order.
      #
      # POST /v1/orders/{order_id}/acceptance
      # @param order_id [String]
      # @param body [Hash, nil] request body (also accepted as keywords)
      # @param idempotency_key [String, nil] your own key; a fresh UUID is sent when omitted
      # @return [Models::Order]
      # @raise [ListoDelivery::Error]
      def accept(order_id, body = nil, idempotency_key: nil, **fields)
        @client.execute(
          "POST",
          "/v1/orders/#{Util.segment(order_id)}/acceptance",
          body: Util.body(body, fields),
          idempotent: true,
          idempotency_key: idempotency_key,
          model: Models::Order
        )
      end

      # List orders.
      #
      # GET /v1/orders
      # @param query [Hash, nil] query parameters (also accepted as keywords)
      # @return [Models::OrderList]
      # @raise [ListoDelivery::Error]
      def list(query = nil, **fields)
        @client.execute(
          "GET",
          "/v1/orders",
          query: Util.query(query, fields),
          model: Models::OrderList
        )
      end

      # Reject an order.
      #
      # POST /v1/orders/{order_id}/rejection
      # @param order_id [String]
      # @param body [Hash, nil] request body (also accepted as keywords)
      # @param idempotency_key [String, nil] your own key; a fresh UUID is sent when omitted
      # @return [Models::Order]
      # @raise [ListoDelivery::Error]
      def reject(order_id, body = nil, idempotency_key: nil, **fields)
        @client.execute(
          "POST",
          "/v1/orders/#{Util.segment(order_id)}/rejection",
          body: Util.body(body, fields, required: "rejectOrder"),
          idempotent: true,
          idempotency_key: idempotency_key,
          model: Models::Order
        )
      end

      # Get an order.
      #
      # GET /v1/orders/{id}
      # @param id [String]
      # @return [Models::Order]
      # @raise [ListoDelivery::Error]
      def retrieve(id)
        @client.execute(
          "GET",
          "/v1/orders/#{Util.segment(id)}",
          model: Models::Order
        )
      end
    end
  end
end
