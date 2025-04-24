class TodosController < ApplicationController
  before_action :set_todo, only: [:show, :edit, :update, :destroy, :toggle]
  
  def index
    @todos = current_user.todos.order(created_at: :desc)
    @todo = Todo.new
  end
  
  def create
    @todo = current_user.todos.new(todo_params)
    
    if @todo.save
      redirect_to todos_path, notice: 'Todo was successfully created.'
    else
      @todos = current_user.todos.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end
  
  def update
    if @todo.update(todo_params)
      redirect_to todos_path, notice: 'Todo was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @todo.destroy
    redirect_to todos_path, notice: 'Todo was successfully destroyed.'
  end
  
  def toggle
    @todo.update(completed: !@todo.completed)
    redirect_to todos_path
  end
  
  private
  
  def set_todo
    @todo = current_user.todos.find(params[:id])
  end
  
  def todo_params
    params.require(:todo).permit(:title, :description, :completed, :due_date)
  end
end
