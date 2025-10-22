FactoryBot.define do
  factory :post do
    title { "Post Title #{Faker::Number.unique.number(digits: 2)}" }
    content { "This is the content of the post." }
    association :user
    association :category
  end
end
