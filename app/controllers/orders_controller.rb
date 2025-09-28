class OrdersController < ApplicationController
  before_action :authenticate_user!, only: [:index]

  def index
    @orders = current_user ? current_user.orders.order(created_at: :desc) : []
  end

  def new
    @order = Order.new
  end

  def create
    cart = session[:cart] || {}
    if cart.empty?
      redirect_to root_path, alert: 'Your cart is empty' and return
    end

    @order = Order.new(user: current_user, status: :pending, total_cents: 0)
    cart.each do |product_id, qty|
      product = Product.find(product_id)
      @order.line_items.build(product: product, quantity: qty, price_cents: (product.price * 100).to_i)
    end
    @order.total_cents = @order.line_items.sum { |li| li.price_cents * li.quantity }
    if @order.save
      session[:cart] = {}
      redirect_to order_path(@order), notice: 'Order placed (mock payment)'
    else
      redirect_to cart_path, alert: 'Failed to place order'
    end
  end

  def show
    @order = Order.find(params[:id])
  end
end
