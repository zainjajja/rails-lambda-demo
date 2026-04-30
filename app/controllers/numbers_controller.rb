class NumbersController < ApplicationController
  def index
  end

  def double
    @number = params[:number].to_i
    @result = LambdaClient.double(@number)

    respond_to do |format|
      format.html { render :index }
      format.json { render json: @result }
    end
  end
end
