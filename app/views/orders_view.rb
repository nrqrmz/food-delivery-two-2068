class OrdersView
  def ask_user_for_index(stuff)
    puts "#{stuff}?"
    print '> '
    gets.chomp.to_i - 1
  end

  def display(orders)
    orders.each_with_index do |order, i|
      puts "#{i + 1} #{order.meal.name} for #{order.customer.name} is being delivered by #{order.employee.username}"
    end
  end
end
