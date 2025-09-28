puts "Seeding database..."

# Clear old data
Order.destroy_all
LineItem.destroy_all
Product.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."
admin = User.create!(email: "admin@example.com", password: "password", role: :admin)
customer = User.create!(email: "customer@example.com", password: "password", role: :customer)

puts "Creating categories..."
categories = %w[Electronics Clothing Books].map do |name|
  Category.create!(name: name)
end

puts "Creating products..."
10.times do
  Product.create!(
    title: Faker::Commerce.product_name,
    description: Faker::Lorem.sentence(word_count: 10),
    price: Faker::Commerce.price(range: 10..100),
    inventory: rand(1..50),
    category: categories.sample
  )
end

puts "Creating orders..."
3.times do
  order = Order.create!(user: customer, status: :pending, total_cents: 0)
  products = Product.order("RANDOM()").limit(2)
  products.each do |product|
    qty = rand(1..3)
    order.line_items.create!(product: product, quantity: qty, price_cents: (product.price * 100).to_i)
  end
  order.update!(total_cents: order.line_items.sum { |li| li.price_cents * li.quantity })
end

puts "✅ Done seeding!"
