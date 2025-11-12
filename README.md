# Airbnb Clone - Practice Project

A Ruby on Rails application that replicates core Airbnb functionality, allowing users to browse homes, create listings, and write reviews.

**Note:** This is a practice project built with Ruby on Rails and Claude AI to learn full-stack web development concepts.

## Screenshots

### Main Page - Browse and Filter Homes
![Airbnb Clone Main Page](MainPageScreenshot.png)

### Individual Home Page - View Details and Reviews
![Single Home Page](SingleHomeScreenshot.png)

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
- **Filtering & Sorting** - Filter by availability, state, home type, minimum guests; sort by price and date
- **Average Review Ratings** - Calculated and displayed on main page and individual home pages
- **Price Per Night** - Added to all home listings
- **Image Upload & Display** - Users can upload and view images for home listings
- **Error Handling** - Error messages for missing images and other validation issues
- **Updated Styling** - Refreshed color scheme and improved UI
- **Custom Logo** - Added project branding
- **Seed Data** - Pre-populated database with sample homes, users, and reviews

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

### Authentication & Security
- **Password Authentication** - Implement bcrypt for secure password hashing
- **Session Management** - Enhanced security for user sessions

### Filtering & Sorting
- **Price Range Filter** - Filter homes by minimum and maximum price
- Filter by review rating/star count

### Styling & UI/UX
- **More Advanced Styling** - Further Tailwind CSS enhancements
- Integrate more Turbo and Stimulus features
- Responsive design improvements
- Loading states and transitions

### Data & Validation
- **Null State Handling** - Better empty states for no results, no homes, no reviews
- More extensive validation on all models
- **Testing** - Add comprehensive test coverage (model tests, controller tests, integration tests)

### Advanced Features
- Tagging system for home amenities
- Search functionality with autocomplete
- User profiles with booking history
- Booking system with date range availability
- Favorites/wishlist functionality
- Review statistics and analytics
- Multiple images per home with image galleries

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
