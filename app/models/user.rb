class User < ApplicationRecord
  validates :username, presence: true,
                       uniqueness: { case_sensitive: false },
                       length: { maximum: 50 }

  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :date_of_birth, presence: true
  validates_date :date_of_birth,
    before: -> { Date.current },
    comparison: {
      on_or_after: -> { 120.years.ago },
      message: "must be after 1900"
    },
    compatison: {
      on_or_before: -> { 18.years.ago },
      message: "must be at least 18 years old"
    },
    allow_blank: false
end
