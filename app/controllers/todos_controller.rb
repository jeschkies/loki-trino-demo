class TodosController < ApplicationController
  def index
    @todos = Todo.all
    @todo = Todo.new
  end

  def todo_params
    params.require(:todo).permit(:title, :description, :due_date, :completed)
  end

  def create
    # Strong params don't seem to be working
    @todo = Current.user.todos.create(todo_params)
    @todo.save!
    redirect_to todos_path, notice: "Todo created successfully"
  end

  def toggle_todo
    @todo = Todo.find(params[:id])
    @todo.toggle!
    @todo.save!
    redirect_to todos_path, notice: "Todo updated successfully"
  end

end
