# require "rails_helper"

# RSpec.feature "User Registration", type: :feature do
#   before { Capybara.reset_sessions! }

#   scenario "user signup with valid information", js: true do
#     visit root_path
#     find("a", text: "Signup").click
#     fill_in "Email", with: "test@example.com"
#     fill_in "Password", with: "123456"
#     fill_in "Password confirmation", with: "123456"
#     click_button "Sign up"
#     expect(page).to have_selector("#user-settings")
#   end
# end
