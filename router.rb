# TODO: implement the router of your app.

class Router
  def initialize(meals_controller, customers_controller, sessions_controller, orders_controller)
    @meals_controller = meals_controller
    @customers_controller = customers_controller
    @sessions_controller = sessions_controller
    @orders_controller = orders_controller
    @running = true
  end

  OPTIONS = {
    'manager' => [
      'add a new meal',
      'list all the meals',
      'add a new customer',
      'list all the customers',
      'add a new order',
      'list all the undelivered orders',
      'logout',
      'exit'
    ],
    'rider' => [
      'mark one of my orders as delivered',
      'list all my undelivered orders',
      'logout',
      'exit'
    ]
  }

  def run
    while @running
      @current_user = @sessions_controller.login
      while @current_user
        welcome
        user_action = print_menu_get_action(OPTIONS[@current_user.role])
        @current_user.manager? ? disptach_manager(user_action) : disptach_rider(user_action)
      end
    end
  end

  private

  def disptach_manager(action)
    print `clear`
    case action
    when 1 then @meals_controller.add
    when 2 then @meals_controller.list
    when 3 then @customers_controller.add
    when 4 then @customers_controller.list
    when 5 then @orders_controller.add
    when 6 then @orders_controller.list_undelivered_orders
    when 7 then logout!
    when 8 then stop!
    else
      puts 'Choose a valid option'
    end
  end

  def disptach_rider(action)
    print `clear`
    case action
    when 1 then @orders_controller.mark_as_delivered(@current_user)
    when 2 then @orders_controller.list_my_orders(@current_user)
    when 3 then logout!
    when 4 then stop!
    else
      puts 'Choose a valid option'
    end
  end

  def print_menu_get_action(options)
    options.each_with_index do |option, index|
      puts "#{index + 1} - #{option}"
    end
    puts '-' * 28
    gets.chomp.to_i
  end

  def welcome
    puts
    puts '-' * 28
    puts 'Welcome to Food Delivery 2.0'
    puts '-' * 28
  end

  def logout!
    @current_user = nil
  end

  def stop!
    logout!
    @running = false
  end
end
