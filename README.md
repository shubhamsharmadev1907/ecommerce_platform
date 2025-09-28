# Ecommerce Platform (Rails)

This is a simple yet production-style **Ecommerce Store** built with Ruby on Rails.  
It includes product management, shopping cart, order processing, authentication, and an admin panel.

---

## Features

### Customer Features
- Browse products and categories
- Add products to cart, update quantities, and remove items
- Checkout and place orders (mock payment flow)
- User authentication via [Devise](https://github.com/heartcombo/devise)
- View order history

### Admin Features
- Admin-only dashboard with authentication check
- Manage products (CRUD)
- Manage categories (CRUD)
- Manage and update order status (Pending, Paid, Fulfilled, Cancelled)

### Technical Features
- Rails 7+ application
- PostgreSQL/SQLite database support
- MVC architecture
- Bootstrap 5 styling
- Session-based cart management
- Namespaced controllers for Admin and API

---

## Project Structure

### Controllers
- **Public**: `ProductsController`, `CartsController`, `LineItemsController`, `OrdersController`
- **Users**: `SessionsController`, `RegistrationsController`
- **Admin**: `ProductsController`, `CategoriesController`, `OrdersController`
- **Application**: Global authentication helpers and access control

### Models
- `User` (Devise authentication, roles: admin, customer)
- `Product` (belongs to Category, has many LineItems)
- `Category` (has many Products)
- `Order` (has many LineItems, belongs to User, status enum)
- `LineItem` (belongs to Order and Product)

### Views
- User-facing pages: Products list, product detail, cart, checkout, orders
- User authentication: Login, Signup
- Admin dashboard: Products, Categories, Orders management
- Layouts: `application.html.erb` for public, `admin.html.erb` for admin

---

## Installation

### Prerequisites
- Ruby 3.x
- Rails 7.x
- Bundler
- PostgreSQL (or SQLite for local dev)

### Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/ecommerce_platform.git
   cd ecommerce_platform
   ```

2. Install gems:
   ```bash
   bundle install
   ```

3. Setup database:
   ```bash
   rails db:create db:migrate db:seed
   ```

4. Start the server:
   ```bash
   rails server
   ```

5. Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## Usage

### Customer
- Sign up or log in
- Browse products
- Add products to cart and checkout
- View orders

### Admin
1. Create an admin user via Rails console:
   ```ruby
   user = User.create!(email: "admin@example.com", password: "password", password_confirmation: "password")
   user.update(role: :admin)
   ```
2. Login and access the admin dashboard via `/admin/products`, `/admin/categories`, `/admin/orders`

---

## API Endpoints (Namespace: `/api/v1`)

- `POST /api/v1/auth/login` → Authenticate user and return JWT
- `GET /api/v1/products` → List products
- `GET /api/v1/products/:id` → Show product
- `GET /api/v1/orders` → List user orders
- `POST /api/v1/orders` → Create new order

---

## Database Schema (simplified)

### Users
- email (string)
- encrypted_password (string)
- role (integer: 0 = customer, 1 = admin)

### Products
- title (string)
- description (text)
- price (decimal)
- inventory (integer)
- category_id (FK)

### Categories
- name (string)

### Orders
- user_id (FK)
- status (enum: pending, paid, fulfilled, cancelled)
- total_cents (integer)

### LineItems
- order_id (FK)
- product_id (FK)
- quantity (integer)
- price_cents (integer)

---

## Tech Stack
- **Backend**: Ruby on Rails
- **Auth**: Devise
- **Database**: PostgreSQL / SQLite
- **Frontend**: ERB, Bootstrap 5
- **API**: Rails JSON API

---

## Future Improvements
- Payment gateway integration (Stripe/PayPal)
- Inventory stock management with validations
- Search and filtering for products
- Admin analytics dashboard
- Email notifications for orders

---