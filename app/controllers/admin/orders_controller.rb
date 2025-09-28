module Admin
  class OrdersController < ApplicationController
    layout 'admin'
    def index
      @orders = Order.order(created_at: :desc)
    end

    def show
      @order = Order.find(params[:id])
    end

    def update
      @order = Order.find(params[:id])
      if @order.update(status: params[:order][:status])
        redirect_to admin_order_path(@order), notice: 'Order updated'
      else
        render :show
      end
    end
  end
end
