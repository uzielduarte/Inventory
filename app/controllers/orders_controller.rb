class OrdersController < ApplicationController
  def index
    @orders = Order.all
  end

  def new
    @order = Order.new
    # preparar lista de clientes porque una orden pertenece a un cliente, order depende de customer
    @customers = Customer.all
  end

  def create
    @order = Order.new(params[order_params])
    @order.date = Time.current # asignar fecha automaticamente
    if @order.save
      redirect_to @order, notice: "Orden generada correctamente"
    else
      @customers = Customer.all
      flash.now[:alert] = @order.errors.full_messages
      render :new, status: :unproccesable_entity
    end
  end

  def show
    @order = Order.find(params[:id])
    # uso de has_many :through
    @order_items = @order.order_items.includes(:product)
  end

  private

  def order_params
    params.require(:order).permit(:customer_id)
  end
end
