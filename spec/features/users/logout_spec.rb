# require "rails_helper"

# RSpec.feature "User logout", type: :feature do
#     before { Capybara.reset_sessions! }

#   let!(:user) { create(:user) }

#   scenario "User login and then logout", js: true do
#     user
#     login_as(user, scope: :user)
#     visit root_path

#     find("#user-settings").click
#     click_link "Log out"
#     expect(page).to have_selector("a", text: "Login")
#   end
# end
