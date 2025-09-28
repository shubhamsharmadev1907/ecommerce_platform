class CartsController < ApplicationController
  def show
    cart = session[:cart] || {}
    @items = cart.map do |product_id, qty|
      product = Product.find_by(id: product_id)
      next unless product
      OpenStruct.new(product: product, quantity: qty)
    end.compact
    @total = @items.sum { |it| it.product.price * it.quantity }
  end
end
