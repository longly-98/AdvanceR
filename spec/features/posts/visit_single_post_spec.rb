require "rails_helper"

RSpec.feature "User visit single post", type: :feature do
  let(:user) { create(:user) }
  let(:post) { create(:post) }

  scenario "user visits a single post page", js: true do
    post
    visit root_path

    find(".single-post-card").click
    expect(page).to have_selector("body .modal")
    find(".interested a").click
    expect(page).to have_selector("#single-post-content p", text: post.content)
  end
end
