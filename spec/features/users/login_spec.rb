require "rails_helper"

RSpec.feature "User login", type: :feature do
  let!(:user) { create(:user) }

  scenario "user login with valid information", js: true do
    visit root_path
    find("a", text: "Login").click
    fill_in "Email", with: user.email
    fill_in "Password", with: user.password
    click_button "Log in"
    expect(page).to have_selector("#user-settings")
  end
end
