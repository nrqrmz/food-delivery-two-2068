require_relative '../views/meals_view'
require_relative '../views/orders_view'
require_relative '../views/customers_view'
require_relative '../views/sessions_view'

class OrdersController
  def initialize(meal_repository, customer_repository, employee_repository, order_repository)
    @meal_repository = meal_repository
    @customer_repository = customer_repository
    @employee_repository = employee_repository
    @order_repository = order_repository
    @meals_view = MealsView.new
    @orders_view = OrdersView.new
    @customers_view = CustomersView.new
    @sessions_view = SessionsView.new
  end

  def add
    order = Order.new(meal: retrieve_meal, customer: retrieve_customer, employee: retrieve_rider)
    @order_repository.create(order)

    undelivered_orders
  end

  def list_undelivered_orders
    undelivered_orders
  end

  def list_my_orders(employee)
    orders = @order_repository.my_undelivered_orders(employee)
    @orders_view.display(orders)
  end

  def mark_as_delivered(employee)
    # print all my undelivered orders
    orders = @order_repository.my_undelivered_orders(employee)
    @orders_view.display(orders)
    # ask user for order index
    order_index = @orders_view.ask_user_for_index('order')
    # select the order based on the order index
    order = orders[order_index]
    # mark the order as delivered
    @order_repository.mark(order)

    list_my_orders(employee)
  end

  private

  def undelivered_orders
    orders = @order_repository.undelivered_orders
    @orders_view.display(orders)
  end

  def retrieve_rider
    riders = @employee_repository.all_riders
    @sessions_view.display(riders)
    rider_index = @orders_view.ask_user_for_index('rider')
    riders[rider_index]
  end

  def retrieve_customer
    customers = @customer_repository.all
    @customers_view.display(customers)
    customer_index = @orders_view.ask_user_for_index('customer')
    customers[customer_index]
  end

  def retrieve_meal
    # get all meals from meal repository
    meals = @meal_repository.all
    # print the meals
    @meals_view.display(meals)
    # ask user for meal index
    meal_index = @orders_view.ask_user_for_index('meal')
    # select the meal based on the meal index
    meals[meal_index]
  end
end
