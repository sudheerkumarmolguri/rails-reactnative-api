class AuthController < ApplicationController

    #skip_before_action :authorize_request
    skip_before_action :authorize_request, only: [:login, :signup]


    def login
      user = User.find_by(email: params[:email])
  
      if user&.authenticate(params[:password])
        token = JWT.encode(
          { user_id: user.id, exp: 7.days.from_now.to_i },
          Rails.application.secret_key_base
        )
        render json: { token: token, role: user.role }
      else
        render json: { error: 'Invalid credentials' }, status: :unauthorized
      end
    end

    def signup
      user = User.new(user_params)
  
      if user.save
        token = JsonWebToken.encode(user_id: user.id)
        render json: {
          token: token,
          user: user.slice(:id, :name, :email, :phone, :role)
        }, status: :created
      else
        render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.permit(:name, :email, :phone, :password, :role)
    end

end
