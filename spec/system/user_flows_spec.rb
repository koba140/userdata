require 'rails_helper'

RSpec.describe "UserFlows", type: :system do
  it "allows a user to create an account" do
    visit "/users/new"

    fill_in "Username", with: "testuser"
    fill_in "Email", with: "test@test.com"
    select "1", from: "user_date_of_birth_3i"
    select "January", from: "user_date_of_birth_2i"
    select "2000", from: "user_date_of_birth_1i"
    click_button "Create User"

    expect(page).to have_text("User created successfully")
  end

  it "shows errors when form is submitted empty" do
    visit "/users/new"

    click_button "Create User"

    expect(page).to have_text("Failed to create a user")
  end

  it "rejects users younger than 18" do
    visit "/users/new"

    fill_in "Username", with: "test"
    fill_in "Email", with: "test@test.com"
    dob = 10.years.ago.to_date

    select dob.day.to_s,   from: "user_date_of_birth_3i"
    select dob.strftime("%B"), from: "user_date_of_birth_2i"
    select dob.year.to_s,  from: "user_date_of_birth_1i"


    click_button "Create User"

    expect(page).to have_text("Failed to create a user")
  end

  it "redirects to success page after creation" do
    visit "/users/new"

    fill_in "Username", with: "test"
    fill_in "Email", with: "test@test.com"
    select "1", from: "user_date_of_birth_3i"
    select "January", from: "user_date_of_birth_2i"
    select "2000", from: "user_date_of_birth_1i"
    click_button "Create User"

    expect(page).to have_current_path("/users/success")
  end

  it "shows created users in the list" do
    User.create!(username: "test", email: "test@test.com", date_of_birth: "2000-01-01")

    visit "/users/list"

    expect(page).to have_text("test")
  end

  it "allows user to go back to main page" do
    visit "/users/list"

    click_link "Back to main page"

    expect(page).to have_current_path("/")
  end
end
