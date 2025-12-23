class User < ApplicationRecord
  has_secure_password
  enum role: { rider: 0, driver: 1, admin: 2 }

  validates :email, presence: true, uniqueness: true
  validates :name, :phone, presence: true

end
