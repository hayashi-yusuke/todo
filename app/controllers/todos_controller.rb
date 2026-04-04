class TodosController < ApplicationController
  def index
    @todos = Todo.all
  end

  def create
    Todo.create(title: params[:todo][:title])
    redirect_to root_path
  end

  def destroy
    Todo.find(params[:id]).destroy
    redirect_to root_path
  end
end
