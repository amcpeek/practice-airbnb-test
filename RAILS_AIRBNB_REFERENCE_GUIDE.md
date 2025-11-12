# Rails + Tailwind Airbnb Clone - 90 Min Reference Guide

## Most Used Commands

**Development Workflow:**
- Estimate time & tokens
- State plan & ask for approval
- Skip user-double commands

**Common Commands:**
```bash
rails db:migrate
rails db:seed
rails server
rails tailwindcss:build
./bin/dev
rails generate controller Reviews create destroy
rails test
bundle exec rubocop -a  # Auto-correct safe issues
rails db:reset
```



## 1. INITIAL SETUP (5 min)

### Create New Rails App with Tailwind
```bash
rails new airbnb_clone --css=tailwind --database=postgresql
cd airbnb_clone
```

### Or if already in a project, add Tailwind
```bash
./bin/bundle add tailwindcss-rails
./bin/rails tailwindcss:install
```

### Start Database
```bash
rails db:create
```

---

## 2. GENERATE CORE MODELS (10 min)

### User Model (with Devise - recommended)
```bash
bundle add devise
rails generate devise:install
rails generate devise User
rails generate migration AddDetailsToUsers name:string phone_string avatar:string
```

### Or Simple User Model (faster)
```bash
rails generate model User name:string email:string:uniq password_digest:string avatar:string
```

### Listing Model (Properties)
```bash
rails generate scaffold Listing title:string description:text price:decimal location:string bedrooms:integer bathrooms:integer max_guests:integer user:references
```

### Booking Model
```bash
rails generate model Booking user:references listing:references check_in:date check_out:date guests:integer total_price:decimal status:string
```

### Review Model
```bash
rails generate model Review user:references listing:references rating:integer comment:text
```

### Image Model (for multiple listing photos)
```bash
rails generate model ListingImage listing:references url:string
```

---

## 3. DATABASE COMMANDS

```bash
# Run all migrations
rails db:migrate

# Check migration status
rails db:migrate:status

# Rollback last migration
rails db:rollback

# Reset database (drop, create, migrate)
rails db:reset

# Seed database
rails db:seed
```

---

## 4. ADD ASSOCIATIONS TO MODELS

### In `app/models/user.rb`:
```ruby
has_many :listings, dependent: :destroy
has_many :bookings, dependent: :destroy
has_many :reviews, dependent: :destroy
```

### In `app/models/listing.rb`:
```ruby
belongs_to :user
has_many :bookings, dependent: :destroy
has_many :reviews, dependent: :destroy
has_many :listing_images, dependent: :destroy
validates :title, :price, :location, presence: true
```

### In `app/models/booking.rb`:
```ruby
belongs_to :user
belongs_to :listing
validates :check_in, :check_out, :guests, presence: true
validate :check_out_after_check_in

def check_out_after_check_in
  return if check_out.blank? || check_in.blank?
  errors.add(:check_out, "must be after check in") if check_out <= check_in
end
```

### In `app/models/review.rb`:
```ruby
belongs_to :user
belongs_to :listing
validates :rating, presence: true, inclusion: { in: 1..5 }
```

---

## 5. GENERATE CONTROLLERS & VIEWS

```bash
# Generate controller with actions
rails generate controller Pages home search

# Generate controller for bookings
rails generate controller Bookings index show create new

# Generate controller for reviews
rails generate controller Reviews create destroy
```

---

## 6. ROUTES SETUP

### Add to `config/routes.rb`:
```ruby
Rails.application.routes.draw do
  root "listings#index"

  resources :listings do
    resources :bookings, only: [:new, :create]
    resources :reviews, only: [:create, :destroy]
  end

  resources :bookings, only: [:index, :show, :destroy]

  get "search", to: "listings#search"
  get "dashboard", to: "pages#dashboard"
end
```

---

## 7. QUICK SCAFFOLD ALTERNATIVE (FASTEST - 2 min)

### Generate everything at once
```bash
# Main listing resource with views
rails generate scaffold Listing title:string description:text price:decimal location:string bedrooms:integer bathrooms:integer max_guests:integer image_url:string

# Run migration
rails db:migrate
```

---

## 8. ADD SAMPLE DATA (Seed File)

### Edit `db/seeds.rb`:
```ruby
# Clear existing data
Listing.destroy_all

# Create sample listings
10.times do |i|
  Listing.create!(
    title: "Beautiful Home #{i+1}",
    description: "Cozy and comfortable place to stay",
    price: rand(50..300),
    location: ["New York", "Los Angeles", "Chicago", "Miami", "Seattle"].sample,
    bedrooms: rand(1..4),
    bathrooms: rand(1..3),
    max_guests: rand(2..8),
    image_url: "https://source.unsplash.com/800x600/?apartment,house&sig=#{i}"
  )
end

puts "Created #{Listing.count} listings"
```

### Run seed:
```bash
rails db:seed
```

---

## 9. SERVER & DEVELOPMENT

```bash
# Start Rails server
rails server
# or
rails s

# Start with Tailwind watch (in separate terminal)
./bin/dev

# Rails console
rails console
# or
rails c

# Check routes
rails routes

# Check routes for specific resource
rails routes | grep listing
```

---

## 10. TAILWIND COMMANDS

```bash
# Rebuild Tailwind CSS
rails tailwindcss:build

# Watch for changes (development)
rails tailwindcss:watch

# Build for production
rails tailwindcss:build RAILS_ENV=production
```

---

## 11. USEFUL RAILS GENERATORS

```bash
# Generate migration
rails generate migration AddColumnToTable column:type

# Generate model only
rails generate model ModelName field:type

# Generate controller only
rails generate controller ControllerName action1 action2

# Generate scaffold (model + views + controller)
rails generate scaffold ModelName field:type

# Generate mailer
rails generate mailer BookingMailer

# Destroy/Rollback generator
rails destroy scaffold ModelName
```

---

## 12. QUICK VIEW HELPERS

### In views for listing cards:
```erb
<div class="grid grid-cols-1 md:grid-cols-3 gap-6">
  <% @listings.each do |listing| %>
    <div class="bg-white rounded-lg shadow-md overflow-hidden hover:shadow-xl transition">
      <%= image_tag listing.image_url, class: "w-full h-48 object-cover" %>
      <div class="p-4">
        <h3 class="font-bold text-xl"><%= listing.title %></h3>
        <p class="text-gray-600"><%= listing.location %></p>
        <p class="text-lg font-semibold mt-2">$<%= listing.price %>/night</p>
        <%= link_to "View", listing_path(listing), class: "btn-primary" %>
      </div>
    </div>
  <% end %>
</div>
```

---

## 13. GIT COMMANDS

```bash
# Initialize git (if not already)
git init

# Check status
git status

# Add all files
git add .

# Commit
git commit -m "Initial commit with listings scaffold"

# Create new branch
git checkout -b feature-name

# Push to remote
git push origin main
```

---

## 14. TESTING & DEBUGGING

```bash
# Run all tests
rails test

# Run specific test file
rails test test/models/listing_test.rb

# Check for N+1 queries
# Add to Gemfile: gem 'bullet', group: :development
bundle add bullet --group development
```

---

## 15. AUTHENTICATION QUICK SETUP (if needed)

```bash
# With Devise (recommended)
bundle add devise
rails generate devise:install
rails generate devise User
rails db:migrate

# Generate devise views (for customization)
rails generate devise:views
```

### Or use has_secure_password:
```ruby
# Gemfile
gem 'bcrypt'

# In User model
has_secure_password

# Generate sessions controller
rails generate controller Sessions new create destroy
```

---

## 16. PRODUCTION PREP

```bash
# Precompile assets
rails assets:precompile

# Check for security vulnerabilities
bundle audit

# Run production mode locally
rails server -e production
```

---

## 17. SEARCH FUNCTIONALITY (Quick)

### In `app/controllers/listings_controller.rb`:
```ruby
def index
  if params[:query].present?
    @listings = Listing.where("title ILIKE ? OR location ILIKE ?",
                               "%#{params[:query]}%",
                               "%#{params[:query]}%")
  else
    @listings = Listing.all
  end
end
```

---

## 18. QUICK CONSOLE COMMANDS

```bash
# Open Rails console
rails c

# Create record
Listing.create(title: "Test", price: 100, location: "NYC", bedrooms: 2, bathrooms: 1, max_guests: 4)

# Find records
Listing.all
Listing.first
Listing.find(1)
Listing.where(location: "NYC")

# Update record
listing = Listing.first
listing.update(price: 150)

# Delete record
listing.destroy

# Count records
Listing.count

# Exit console
exit
```

---

## 19. FASTEST PATH (30-40 minutes core features)

```bash
# 1. Create app (2 min)
rails new airbnb_clone --css=tailwind --database=postgresql
cd airbnb_clone
rails db:create

# 2. Generate main scaffold (2 min)
rails generate scaffold Listing title:string description:text price:decimal location:string bedrooms:integer bathrooms:integer max_guests:integer image_url:string
rails db:migrate

# 3. Add seed data (3 min)
# Edit db/seeds.rb with sample data
rails db:seed

# 4. Set root route (1 min)
# config/routes.rb: root "listings#index"

# 5. Style with Tailwind (10-15 min)
# Edit app/views/listings/index.html.erb

# 6. Add search (5 min)
# Add search form and filter logic to controller

# 7. Add bookings scaffold (3 min)
rails generate scaffold Booking listing_id:integer check_in:date check_out:date guests:integer total_price:decimal
rails db:migrate

# 8. Test everything (5-10 min)
rails server
```

---

## 20. COMMON ERRORS & FIXES

```bash
# Port already in use
kill -9 $(lsof -ti:3000)

# Yarn install issues
yarn install --check-files

# Database doesn't exist
rails db:create

# Migration pending
rails db:migrate

# Asset pipeline issues
rails assets:clobber
rails assets:precompile

# Tailwind not loading
./bin/rails tailwindcss:build
```

---

## TIME ALLOCATION STRATEGY (90 min)

- **0-10 min**: Setup Rails app, create database
- **10-25 min**: Generate scaffolds (Listings, Bookings)
- **25-40 min**: Add seed data, set up routes, associations
- **40-65 min**: Style with Tailwind, improve UI
- **65-80 min**: Add search, filters, key features
- **80-90 min**: Test, fix bugs, final polish

---

## QUICK WINS FOR DEMO

1. Use `scaffold` for speed - generates everything
2. Use Unsplash for images: `https://source.unsplash.com/800x600/?apartment&sig=#{id}`
3. Focus on listings CRUD first
4. Add basic search/filter
5. Keep bookings simple (form + confirmation)
6. Use Tailwind utility classes for quick styling
7. Seed realistic data to make it look professional

---

## TAILWIND CLASSES QUICK REFERENCE

```
Container: container mx-auto px-4
Grid: grid grid-cols-1 md:grid-cols-3 gap-6
Card: bg-white rounded-lg shadow-md p-6
Button: bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600
Input: border border-gray-300 rounded px-3 py-2 w-full
Text: text-gray-700 text-lg font-semibold
Spacing: mt-4 mb-4 mx-auto p-4
```

Good luck with your interview!
