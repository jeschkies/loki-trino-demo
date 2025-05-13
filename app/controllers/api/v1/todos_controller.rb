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
    logger.info "msg='listing todos' user_id=#{@user.id}"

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

    logger.info "msg='toggling todo' user_id=#{@user.id} todo_id=#{@todo.id} before=#{@todo.completed}"

    @todo.toggle!
    @todo.save!
    render json: @todo.to_json
  end
  
end
