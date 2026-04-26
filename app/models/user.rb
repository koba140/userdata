class User < ApplicationRecord
  validates :username, presence: true,
                       uniqueness: { case_sensitive: false },
                       length: { maximum: 50 }

  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :date_of_birth, presence: true
  validates :date_of_birth, comparison: {
    less_than_or_equal_to: -> { 18.years.ago.to_date },
    message: "must be at least 18 years old"
  }

  validates :date_of_birth, comparison: {
    greater_than_or_equal_to: -> { 120.years.ago.to_date },
    message: "must be within the last 120 years"
}
end
