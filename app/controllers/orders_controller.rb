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
    @order_items = @order.order_items.includes(:product)

    # Productos con stocks positivos
    @available_products = Product.where("stock > 0")
    # Diccionario id-precio en formato JSON
    @products_prices_json = @available_products.pluck(:id, :unit_sale_price).to_h.to_json

    @new_order_item = OrderItem.new
  end

  private

  def order_params
    params.require(:order).permit(:customer_id)
  end
end
