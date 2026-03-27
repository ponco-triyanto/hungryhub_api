class RestaurantsController < ApplicationController
  def index
    restaurants = Restaurant.all
    render_success(restaurants)
  end

  def show
    restaurant = Restaurant.includes(:menu_items).find_by(id: params[:id])
    return render_error("Restaurant not found", :not_found) unless restaurant

    render_success(restaurant.as_json(include: :menu_items))
  end

  def create
    restaurant = Restaurant.new(restaurant_params)

    if restaurant.save
      render_success(restaurant, :created)
    else
      render_error(restaurant.errors.full_messages)
    end
  end

  def update
    restaurant = Restaurant.find_by(id: params[:id])
    return render_error("Restaurant not found", :not_found) unless restaurant

    if restaurant.update(restaurant_params)
      render_success(restaurant)
    else
      render_error(restaurant.errors.full_messages)
    end
  end

  def destroy
    restaurant = Restaurant.find_by(id: params[:id])
    return render_error("Restaurant not found", :not_found) unless restaurant

    restaurant.destroy
    render_success({ message: "Deleted" })
  end

  private

  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :phone, :opening_hours)
  end
end