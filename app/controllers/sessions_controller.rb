require_relative '../views/sessions_view'

class SessionsController
  def initialize(employee_repository)
    @employee_repository = employee_repository
    @view = SessionsView.new
  end

  def login
    # ask for username
    # ask for password
    username = @view.ask_user_for('username') # symbol unique id / string not a unique id
    password = @view.ask_user_for('password')
    # find the employee based on the username
    employee = @employee_repository.find_by_username(username) # employee instance / nil

    # validate the employee and their password
    if employee && employee.password == password
      @view.welcome(username)

      # employee instance
      employee
    else
      @view.wrong_credentials

      # recursive call to login
      login
    end
  end
end
