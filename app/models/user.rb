class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validate :secure_password

  private

  def secure_password
    return if password.blank?

    unless password =~ /(?=.*[A-Z])(?=.*\d)(?=.*[!@#$&*])(?=.{8,})/
      errors.add(:password, 'must be at least 8 characters long, include one uppercase letter, one number, and one special character (!@#$&*)')
    end
  end
end
