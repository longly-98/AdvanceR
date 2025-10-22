FactoryBot.define do
  factory :category do
    name { "Category #{Faker::Number.unique.number(digits: 2)}" }
    branch { "Branch #{Faker::Number.unique.number(digits: 2)}" }
  end
end
