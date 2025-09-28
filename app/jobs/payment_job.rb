class PaymentJob
  include Sidekiq::Worker

  def perform(order_id, payment_method = {})
    order = Order.find(order_id)
    # Mock payment processing for demo
    order.update(status: :paid)
  rescue => e
    order.update(status: :cancelled) if order
  end
end
