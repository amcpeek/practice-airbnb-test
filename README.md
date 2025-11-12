# Airbnb Clone - Practice Project

A Ruby on Rails application that replicates core Airbnb functionality, allowing users to browse homes, create listings, and write reviews.

## Tech Stack

- **Framework:** Ruby on Rails 7
- **Database:** SQLite (development)
- **Frontend:** Turbo, Stimulus, Tailwind CSS
- **Ruby Version:** 3.x

## Features

### Implemented
- **User Authentication** - Simplified login without passwords (for demonstration purposes)
- **Home Listings (CRUD)** - Users can create, read, update, and delete home listings
- **Reviews (CRUD)** - Users can create, read, update, and delete reviews
- **Ownership Validation** - Users can only edit their own homes
- **Review Validation** - Users cannot review their own homes or leave multiple reviews on the same home
- **Seed Data** - Pre-populated database with sample homes, users, and reviews

### Current Limitations
- **No Password Authentication** - Passwords were skipped for time constraints; login is email-based only
- **No Image Uploads** - Home images not yet implemented
- **No Filtering/Sorting** - Main page doesn't have filters or sort options yet
- **Basic Styling** - Limited use of Tailwind features

## Prerequisites

- Ruby 3.x
- Rails 7.x
- SQLite3
- Node.js and Yarn (for asset compilation)

## Installation & Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd practice-airbnb-test
   ```

2. **Install dependencies**
   ```bash
   bundle install
   yarn install
   ```

3. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Start the Rails server**
   ```bash
   rails server
   ```

5. **Visit the application**
   Open your browser to `http://localhost:3000`

## How to Use

### Logging In

You have three options to access the application:

1. **Create a new account** - Click "Sign Up" and enter your email and name
2. **Log in as a seed data user** - Use one of these pre-existing accounts:
   - Email: `luna.paints.clouds@gmail.com`
   - Or any other email from the seed data (check `db/seeds.rb`)
3. **Note:** No password is required - just enter the email address

### Using the Application

- **Browse Homes** - View all available homes on the main page
- **View Home Details** - Click on a home to see full details and reviews
- **Create a Home** - Click "Add New Home" and fill out the form
- **Edit Your Homes** - Navigate to your home's detail page and click "Edit"
- **Write Reviews** - On any home detail page (except your own), write a review
- **Edit Your Reviews** - Find your review and click "Edit"

### Validation Rules

- Users can only edit/delete their own homes
- Users cannot review their own homes
- Users can only leave one review per home
- Users can only edit/delete their own reviews

## Database Schema

The application uses three main models:

- **Users** - first_name, last_name, email
- **Homes** - address, state, num_guests, available, owner_id, price_per_night, home_type, date_posted, date_updated
- **Reviews** - author_id, home_id, title, stars (1-5), description, publish

For detailed schema information, see [PROJECT_PLAN.MD](PROJECT_PLAN.MD)

## Future Enhancements

If there was more time, the following features would be added:

### Filtering & Sorting
- Filter homes by state or region
- Filter by home type (apartment, house, condo)
- Filter by number of guests
- Filter by price range
- Sort by price (high to low, low to high)
- Filter by availability
- Filter by review rating/star count

### Images & Media
- Image uploads for home listings
- Multiple images per home
- Image galleries on detail pages

### Styling & UI/UX
- Enhanced Tailwind CSS styling
- Integrate more Turbo and Stimulus features
- Redesign main page to look more like actual Airbnb with square tags
- Responsive design improvements
- Loading states and transitions

### Data & Validation
- More extensive validation on all models
- Comprehensive error handling
- Null state handling (empty states, no results)
- Prevent null values where they shouldn't be allowed
- Password authentication (bcrypt)

### Advanced Features
- Tagging system for home amenities
- Search functionality
- User profiles
- Booking system
- Favorites/wishlist
- Date range availability
- Review statistics and analytics

## Project Structure

```
app/
├── controllers/   # Application controllers
├── models/        # Data models (User, Home, Review)
├── views/         # ERB templates
├── javascript/    # Stimulus controllers
└── assets/        # Stylesheets and images

db/
├── migrate/       # Database migrations
└── seeds.rb       # Seed data

config/
└── routes.rb      # Application routes
```

## Testing

Currently, no automated tests are implemented. Future additions would include:
- Model tests (validations, associations)
- Controller tests (CRUD operations)
- Integration tests (user flows)

## Contributing

This is a practice project. Feel free to fork and experiment!

## License

This project is for educational purposes.
