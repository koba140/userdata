require "rails_helper"

RSpec.describe User, type: :model do
  let(:valid_user) do
    User.new(
      username: "testuser",
      email: "test@example.com",
      date_of_birth: 20.years.ago.to_date
    )
  end

  describe "validations" do
    it "is valid with valid attributes" do
      expect(valid_user).to be_valid
    end

    # ----------------------
    # Username
    # ----------------------

    it "is invalid without username" do
      user = valid_user.dup
      user.username = nil
      expect(user).not_to be_valid
    end

    it "is invalid if username is too long" do
      user = valid_user.dup
      user.username = "a" * 51
      expect(user).not_to be_valid
    end

    it "is invalid with duplicate username (case insensitive)" do
      valid_user.save!
      user = valid_user.dup
      user.username = valid_user.username.upcase
      expect(user).not_to be_valid
    end

    # ----------------------
    # Email
    # ----------------------

    it "is invalid without email" do
      user = valid_user.dup
      user.email = nil
      expect(user).not_to be_valid
    end

    it "is invalid with bad email format" do
      user = valid_user.dup
      user.email = "invalid_email"
      expect(user).not_to be_valid
    end

    it "is invalid with duplicate email (case insensitive)" do
      valid_user.save!
      user = valid_user.dup
      user.email = valid_user.email.upcase
      expect(user).not_to be_valid
    end

    # ----------------------
    # Date of birth
    # ----------------------

    it "is invalid without date_of_birth" do
      user = valid_user.dup
      user.date_of_birth = nil
      expect(user).not_to be_valid
    end

    it "is invalid if date_of_birth is in the future" do
      user = valid_user.dup
      user.date_of_birth = Date.tomorrow
      expect(user).not_to be_valid
    end

    it "is invalid if older than 120 years" do
      user = valid_user.dup
      user.date_of_birth = 121.years.ago.to_date
      expect(user).not_to be_valid
    end

    it "is invalid if younger than 18" do
      user = valid_user.dup
      user.date_of_birth = 10.years.ago.to_date
      expect(user).not_to be_valid
    end
  end
end
