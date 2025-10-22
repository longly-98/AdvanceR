require "rails_helper"

RSpec.describe Category, type: :model do
  context "associations" do
    it "has many posts" do
      assc = described_class.reflect_on_association(:posts)
      expect(assc.macro).to eq :has_many
    end
  end
end
