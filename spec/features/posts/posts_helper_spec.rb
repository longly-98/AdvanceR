require "rails_helper"

RSpec.describe PostsHelper, type: :helper do
  context "#create_new_post_partial_path" do
    it "returns signed_in partial path when user is signed in" do
      allow(helper).to receive(:user_signed_in?).and_return(true)
      expect(helper.create_new_post_partial_path).to eq "posts/branch/create_new_post/signed_in"
    end

    it "returns signed_out partial path when user is not signed in" do
      allow(helper).to receive(:user_signed_in?).and_return(false)
      expect(helper.create_new_post_partial_path).to eq "posts/branch/create_new_post/not_signed_in"
    end
  end

  context "#all_categories_button_partial_path" do
    it "returns all_selected partial path when params[:category] is blank" do
      allow(helper).to receive(:params).and_return({ category: nil })
      expect(helper.all_categories_button_partial_path).to eq "posts/branch/categories/all_selected"
    end

    it "returns all_not_selected partial path when params[:category] is present" do
      allow(helper).to receive(:params).and_return({ category: "Tech" })
      expect(helper.all_categories_button_partial_path).to eq "posts/branch/categories/all_not_selected"
    end
  end

  context "#no_posts_partial_path" do
    it "returns no_posts partial path when @posts is empty" do
      assign(:posts, [])
      expect(helper.no_posts_partial_path).to eq "posts/branch/no_posts"
    end

    it "returns empty_partial path when @posts is not empty" do
      assign(:posts, [ double("Post") ])
      expect(helper.no_posts_partial_path).to eq "shared/empty_partial"
    end
  end

  context "#post_format_partial_path" do
    it "returns home_page partial path when current page is root_path" do
      allow(helper).to receive(:current_page?).with(root_path).and_return(true)
      expect(helper.post_format_partial_path).to eq "posts/post/home_page"
    end

    it "returns branch_page partial path when current page is not root_path" do
      allow(helper).to receive(:current_page?).with(root_path).and_return(false)
      expect(helper.post_format_partial_path).to eq "posts/post/branch_page"
    end
  end
end
