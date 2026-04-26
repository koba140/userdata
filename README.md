# User Management App (Rails)

A simple user management application built with Ruby on Rails.  
It allows you to create users, validate their data, and view a list of all users.

---

## 🚀 Features

- Create a new user with:
  - Username
  - Email
  - Date of Birth
- Validations:
  - Username: required, unique, max length 50
  - Email: required, unique, valid format
  - Date of Birth:
    - must be present
    - must be in the past
    - must be at least 18 years old
    - must not be older than 120 years
- View all users in a table
- Basic styled UI
- RSpec test suite

---

## 🛠️ Tech Stack

- Ruby on Rails  
- PostgreSQL  
- RSpec + Capybara  
- HTML / CSS  





