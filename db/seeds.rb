# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Post.find_or_create_by!(titles: "Welcome to My Blog", body: "This is the first post on my blog. Stay tuned for more updates!") do |post|
# end

# Post.find_or_create_by!(
#   titles: "Welcome to My Blog",
#   body: "This is the first post on my blog. Stay tuned for more updates!"
# )


# posts_data = [
#   {
#     id: 1,
#     titles: "hello word!",
#     body: "first test text",
#     created_at: "2025-08-19T12:26:02.721Z",
#     updated_at: "2025-08-19T12:26:02.721Z"
#   },
#   {
#     id: 2,
#     titles: "sub bitch",
#     body: "im your daddy",
#     created_at: "2025-08-19T12:26:59.028Z",
#     updated_at: "2025-08-19T12:29:42.165Z"
#   },
#   {
#     id: 3,
#     titles: "to you",
#     body: "sick mai duck",
#     created_at: "2025-08-19T12:31:22.804Z",
#     updated_at: "2025-08-19T12:32:26.502Z"
#   }
# ]

# posts_data.each do |attrs|
#   Post.find_or_create_by!(id: attrs[:id]) do |post|
#     post.titles     = attrs[:titles]   # bạn đang dùng "titles" (số nhiều)
#     post.body       = attrs[:body]
#     post.created_at = attrs[:created_at]
#     post.updated_at = attrs[:updated_at]
#   end
# end

# Post.delete_all

# # Dữ liệu từ JSON
# posts_data = [
#   {titles: "hello word!", body: "first test text" },
#   {titles: "sub bitch",   body: "im your daddy" },
#   {titles: "to you",      body: "sick mai duck" }
# ]

# posts_data.each do |attrs|
#   Post.create!(attrs)
# end

Post.delete_all

User.create!(email: "user@example.com", name: "Example User", password: "password", password_confirmation: "password")

posts_data = [
  { title: "hello word!", body: "first test text", user_id: User.first.id, views: 10 },
  { title: "sub bitch",   body: "im your daddy", user_id: User.first.id, views: 0 },
  { title: "to you",      body: "sick mai duck", user_id: User.first.id, views: 0 }
]

Post.create!(posts_data)

10.times do |i|
  Post.create!(title: "Post ##{i + 1}", body: "This is the body of post ##{i + 1}", user_id: User.first.id)
end