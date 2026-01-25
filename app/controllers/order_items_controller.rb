class OrderItemsController < ApplicationController
  def create
    # Buscar la orden por el ID que viene en la URL por anidamiento
    @order = Order.find(params[:order_id])
    # Construir un Item vinculado a esa orden
    @order_item = @order.order_items.build(order_item_params)

    if @order_item.save
      # Si seguarda correctamente, se procede a reducir el stock mediante el callback after_create
      redirect_to order_path(@order), notice: "Producto agredado exitosamente al carrito."
    else
      # Mostramos el error en la vista show de orders
      flash.now[:alert] = @order_item.errors.full_messages
      # Cargamos de nuevo los datos necesarios para la vista show de orders
      @order_items = @order.order_items.includes(:product)
      render "orders/show", status: :unproccesable_entity
    end
  end

  def destroy
    @order_item = OrderItem.find(params[:id])
    @order = @order_item.order

    if @order_item.destroy
      redirect_to order_path(@order), notice: "Producto eliminado exitosamente del carrito"
    else
      redirect_to order_path(@order), alert: "No se pude borrar la orden del carrito."
    end
  end


  private

  def order_item_params
    params.require(:order_item).permit(:product_id, :quantity, :unit_price)
  end
end
