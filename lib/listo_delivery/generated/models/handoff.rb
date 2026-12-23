# frozen_string_literal: true

# GENERATED from Listo's API definition (API 1.65.0). Do not edit by hand:
# this file is rewritten whenever the SDK is regenerated.

module ListoDelivery
  module Models
    # One time the WhatsApp assistant stopped in a customer's chat at one of your stores and handed it to a person.
    class Handoff < Model
      TYPES = {
        "id" => nil,
        "conversation_id" => nil,
        "store_id" => nil,
        "test" => nil,
        "status" => nil,
        "kind" => nil,
        "customer_told" => nil,
        "summary" => nil,
        "summary_locale" => nil,
        "reason" => nil,
        "reason_locale" => nil,
        "customer" => ["model", "Handoff::Customer"],
        "order_id" => nil,
        "conversation_url" => nil,
        "stopped_at" => nil,
        "ended_at" => nil,
        "ended_by" => nil
      }.freeze

      # The hand-off id, `hof_` prefixed.
      # @return [String]
      def id
        read("id")
      end

      # The `cnv_` id of the customer's chat.
      # @return [String]
      def conversation_id
        read("conversation_id")
      end

      # The `st_` id of the store the chat was at when the assistant stopped.
      # @return [String, nil]
      def store_id
        read("store_id")
      end

      # True when the store was in test mode when the assistant stopped, and false for a live one.
      # @return [Boolean]
      def test
        read("test")
      end

      # `open`: the chat still needs a person.
      # One of: "open", "ended".
      # @return [String]
      def status
        read("status")
      end

      # `assistant_paused`: the assistant stopped answering in this chat until it is handed back.
      # One of: "assistant_paused", "assistant_continues".
      # @return [String]
      def kind
        read("kind")
      end

      # Whether the customer was told a person will write.
      # @return [Boolean]
      def customer_told
        read("customer_told")
      end

      # One sentence saying why the assistant stopped, for the person who takes the chat, in the restaurant's language (`summary_locale`).
      # @return [String, nil]
      def summary
        read("summary")
      end

      # The language `summary` is written in.
      # One of: "es-MX", "en", nil.
      # @return [String, nil]
      def summary_locale
        read("summary_locale")
      end

      # The assistant's own one-sentence reason for handing the chat over, exactly as she wrote it, in `reason_locale`.
      # @return [String, nil]
      def reason
        read("reason")
      end

      # The language `reason` is written in.
      # One of: "es-MX", "en", nil.
      # @return [String, nil]
      def reason_locale
        read("reason_locale")
      end

      # Who wrote to the restaurant.
      # @return [Models::Handoff::Customer]
      def customer
        read("customer")
      end

      # The `ord_` id of the customer's newest order that is still in progress at one of your stores in the same mode, when there is one, so your...
      # @return [String, nil]
      def order_id
        read("order_id")
      end

      # The console address of the chat, for a person signed in to the restaurant.
      # @return [String]
      def conversation_url
        read("conversation_url")
      end

      # When the assistant stopped.
      # @return [String]
      def stopped_at
        read("stopped_at")
      end

      # When the chat stopped needing a person.
      # @return [String, nil]
      def ended_at
        read("ended_at")
      end

      # The act that made the chat stop needing a person.
      # One of: "handed_back", "resolved", "timed_out", "assistant_switched_off", "cleared_automatically", "customer_moved_on", "limit_raised", nil.
      # @return [String, nil]
      def ended_by
        read("ended_by")
      end

      # Who wrote to the restaurant.
      class Customer < Model
        TYPES = {
          "name" => nil,
          "phone" => nil
        }.freeze

        # The customer's name, when the restaurant has one for this number.
        # @return [String, nil]
        def name
          read("name")
        end

        # E.164.
        # @return [String]
        def phone
          read("phone")
        end
      end
    end
  end
end
