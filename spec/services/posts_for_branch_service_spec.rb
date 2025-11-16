require "rails_helper"
require "./app/services/posts_for_branch_service"

describe PostsForBranchService do
  context "#call" do
    let(:excluded_posts) { create_list(:post, 2) }
    let(:category) { create(:category, branch: "hobby") }
    let(:post1) { create(:post, title: "Ruby on Rails tips", category: category) }

    it "returns all posts when category and search are blank" do
      more_posts = create_list(:post, 2, category: category)
      list_posts = [ post1 ] + more_posts
      expect(PostsForBranchService.new(branch: "hobby").call).to eq list_posts
    end

    it "returns searched posts when category is blank and search is present" do
      expect(PostsForBranchService.new(branch: "hobby", search: "Rails").call).to eq [ post1 ]
    end

    it "returns categorized posts when category is present and search is blank" do
      expect(PostsForBranchService.new(branch: "hobby", category: category.name).call).to eq [ post1 ]
    end

    it "returns categorized and searched posts when both category and search are present" do
      expect(PostsForBranchService.new(branch: "hobby", category: category.name, search: "Rails").call).to eq [ post1 ]
    end
  end
end
