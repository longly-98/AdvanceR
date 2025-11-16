require "rails_helper"

RSpec.describe Post, type: :model do
  context "associations" do
    it "belongs to user" do
      assc = described_class.reflect_on_association(:user)
      expect(assc.macro).to eq :belongs_to
    end

    it "belongs to category" do
      assc = described_class.reflect_on_association(:category)
      expect(assc.macro).to eq :belongs_to
    end
  end

  context "scopes" do
    it "default_scope includes user and orders by created_at desc" do
      first_post = create(:post)
      second_post = create(:post)
      expect(Post.all).to eq [ second_post, first_post ]
    end

    it "by_branch scope filters posts by branch" do
      category = create(:category)
      create(:post, category: category)
      create_list(:post, 10)
      posts = Post.by_branch(category.branch)
      expect(posts.count).to eq 1
      expect(posts.first.category.branch).to eq category.branch
    end

    it "by_category scope filters posts by branch and category name" do
      category = create(:category)
      create(:post, category: category)
      create_list(:post, 10)
      posts = Post.by_category(category.branch, category.name)
      expect(posts.count).to eq 1
      expect(posts.first.category.name).to eq category.name
    end

    it "search scope filters posts by title or content" do
      post = create(:post, title: "UniqueTitle", content: "Some unique content")
      create_list(:post, 10)
      posts_by_title = Post.search("UniqueTitle")
      posts_by_content = Post.search("unique content")
      expect(posts_by_title.count).to eq 1
      expect(posts_by_title.first).to eq post
      expect(posts_by_content.count).to eq 1
      expect(posts_by_content.first).to eq post
    end
  end
end
