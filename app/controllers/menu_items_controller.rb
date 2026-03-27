class MenuItemsController < ApplicationController
  def index
    items = MenuItem.where(restaurant_id: params[:restaurant_id])

    # filter by category
    if params[:category].present?
      items = items.where(category: params[:category])
    end

    # search by name
    if params[:search].present?
      items = items.where("name LIKE ?", "%#{params[:search]}%")
    end

    # pagination
    items = items.page(params[:page]).per(5)

    render_success(items)
  end

  def create
    item = MenuItem.new(menu_item_params.merge(restaurant_id: params[:restaurant_id]))

    if item.save
      render_success(item, :created)
    else
      render_error(item.errors.full_messages)
    end
  end

  def update
    item = MenuItem.find_by(id: params[:id])
    return render_error("Menu item not found", :not_found) unless item

    if item.update(menu_item_params)
      render_success(item)
    else
      render_error(item.errors.full_messages)
    end
  end

  def destroy
    item = MenuItem.find_by(id: params[:id])
    return render_error("Menu item not found", :not_found) unless item

    item.destroy
    render_success({ message: "Deleted" })
  end

  private

  def menu_item_params
    params.require(:menu_item).permit(:name, :description, :price, :category, :is_available)
  end
end