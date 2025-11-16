class Post < ApplicationRecord
  belongs_to :category
  belongs_to :user

  default_scope -> { includes(:user).order(created_at: :desc) }

  scope :by_branch, ->(branch) {
    joins(:category).where(categories: { branch: branch })
  }

  scope :by_category, ->(branch, cat) {
    joins(:category).where(categories: { branch: branch, name: cat })
  }

  scope :search, ->(key) {
    where("title ILIKE lower(?) OR content ILIKE lower(?)", "%#{key}%", "%#{key}%")
  }
end
