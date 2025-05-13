class Api::V1::TodosController < ActionController::API
  before_action :authenticate

  def authenticate
    userId = request.headers["X-Scope-OrgID"]
    @user = User.find(userId.to_i)
  rescue => e
    handle_bad_authentication(e)
  end

  def handle_bad_authentication(e)
    render json: { message: "Bad credentials", error: e.message }, status: :unauthorized
  end

  def index
    @todos = @user.todos
    render json: @todos.to_json
  end

  def create
    @todo = @user.todos.create(todo_params)
    @todo.save!
    render json: @todo.to_json
  end

  def toggle_todo
    @todo = Todo.find(params[:id])
    @todo.toggle!
    @todo.save!
    render json: @todo.to_json
  end
  
end
