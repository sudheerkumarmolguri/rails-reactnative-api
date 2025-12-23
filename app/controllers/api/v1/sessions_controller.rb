class Api::V1::SessionsController < ApplicationController
  skip_before_action :authorize_request, only: [:create, :signup]

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JwtService.encode(user_id: user.id)
      render json: { 
        token: token, 
        user: user.as_json(only: [:id, :name, :email, :phone, :role]) }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  def signup
    user = User.new(user_params)

    if user.save
      render json: { message: 'Signup successful' },
      
      user: user.as_json(only: [:id, :name, :email, :phone, :role]),  status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.permit(:name, :email, :phone, :password, :role)
  end



end
