class LineItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    cart = session[:cart] ||= {}
    cart[product.id.to_s] = (cart[product.id.to_s] || 0) + (params[:quantity].to_i.nonzero? || 1)
    session[:cart] = cart
    redirect_back fallback_location: root_path, notice: 'Added to cart'
  end

  def update
    cart = session[:cart] || {}
    if params[:quantity].to_i > 0
      cart[params[:id]] = params[:quantity].to_i
    else
      cart.delete(params[:id])
    end
    session[:cart] = cart
    redirect_to cart_path
  end

  def destroy
    cart = session[:cart] || {}
    cart.delete(params[:id])
    session[:cart] = cart
    redirect_to cart_path, notice: 'Removed'
  end
end
