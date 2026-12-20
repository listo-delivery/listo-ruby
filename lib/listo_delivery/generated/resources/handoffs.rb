# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.64.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Resources
    # Operations under "handoffs".
    class Handoffs
      # @api private
      def initialize(client)
        @client = client
      end

      # List handoffs.
      #
      # GET /v1/handoffs
      # @param query [Hash, nil] query parameters (also accepted as keywords)
      # @return [Models::HandoffList]
      # @raise [ListoDelivery::Error]
      def list(query = nil, **fields)
        @client.execute(
          "GET",
          "/v1/handoffs",
          query: Util.query(query, fields),
          model: Models::HandoffList
        )
      end

      # Get a handoff.
      #
      # GET /v1/handoffs/{id}
      # @param id [String]
      # @return [Models::Handoff]
      # @raise [ListoDelivery::Error]
      def retrieve(id)
        @client.execute(
          "GET",
          "/v1/handoffs/#{Util.segment(id)}",
          model: Models::Handoff
        )
      end
    end
  end
end
