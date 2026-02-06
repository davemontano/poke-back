class Session < ApplicationRecord
  belongs_to :user

  before_validation :generate_token, on: :create

  private
  def generate_token
    self.token = SecureRandom.base58(32)
  end
end
