# Airbnb Clone - Project Plan

## Database Schema

### Table: Homes
**Fields:**
- `address` (string)
- `state` (string)
- `num_guests` (integer) - number of guests
- `available` (boolean)
- `owner_id` (foreign key) - connects to users table
- `date_posted` (datetime)
- `date_updated` (datetime)
- `price_per_night` (decimal: 8,2) - price per night
- `home_type` (string) - e.g., apartment, house, condo

**CRUD Operations:**
- Full CRUD for homes

### Table: Reviews
**Fields:**
- `author_id` (foreign key) - connects to users table
- `home_id` (foreign key) - connects to homes table
- `title` (string)
- `stars` (integer) - range 1-5
- `description` (text)
- `publish` (boolean)

**CRUD Operations:**
- CRUD for the author only

**Constraints:**
- Users limited to one review per home

### Table: Users
**Fields:**
- `first_name` (string)
- `last_name` (string)
- `email` (string)
- `password` (string) - only if time permits

**Note:** All fields are optional for now (validation can be added later)

---

## Pages & Features

### Main Page (All Homes)
**Core Features:**
- Display all homes as cards in a grid layout
- Each card shows: home image (placeholder initially), price per night, location, home type
- Ability to add new homes
- NO edit/delete buttons on this page (only available on individual home page)
- NO review details shown on cards

**Later Additions:**
- Filter by state
- Filter by home type
- Sort by price (high to low, low to high)

### Individual Home Page
**Layout:**
- Top section: All home details (address, state, guests, price per night, type, availability)
- Bottom section: Reviews displayed as cards

**Features:**
- Display all reviews with stars, title, description, and author name
- Ability to add a new review (one per user per home)
- Edit/delete buttons for home info (only on this page, not on main page)

---

## Seed Data (Required)
**Must include sample data for testing:**
- At least 5-10 homes with varied:
  - Locations (different states)
  - Home types
  - Price ranges
  - Guest capacities
- At least 3-5 users
- At least 10-15 reviews spread across different homes
- Mix of available and unavailable homes

---

## Design Decisions

1. **Review Association:** Reviews are associated with specific homes (one review per user per home)
2. **Price Display:** Display price per night with $ symbol
3. **Edit/Delete Controls:** Only shown on individual home pages, not on main page
4. **Field Validation:** All fields are optional for now (can add validation as reach feature)

---

## Reach Features

### Phase 1 - Enhanced Functionality
- Display "available" status on home cards
- Show number of guests on cards
- Display review count on cards
- Show "recently posted" badge for homes posted within 7 days
- Add image uploads for homes

### Phase 2 - User Authentication & Permissions
- Users can publish/unpublish their reviews
- Users can publish/unpublish their homes
- User login system
- Users can only edit their own reviews and homes

### Phase 3 - Testing
- Unit tests for models (validations, associations)
- Controller tests for all CRUD operations
- Integration tests for key user flows
- Test edge cases (invalid data, boundary values)

### Phase 4 - Error & Null State Handling
- Error states for failed form submissions
- Empty state when no homes are available
- Empty state when a home has no reviews
- Loading states for async operations
- 404 pages for missing resources
- Validation error messages displayed to users

### Phase 5 - Extensive Validation
- Backend validations:
  - Email format validation
  - Price must be positive
  - Stars must be 1-5
  - Required field presence validation
  - String length limits
  - Min/max price ranges
  - Min/max number of guests
- Frontend validations:
  - Form field validation before submission
  - Real-time validation feedback
  - Prevent submission of invalid data

### Phase 6 - Polish
- CSS styling and responsive design
- Image optimization
- Accessibility improvements (ARIA labels, keyboard navigation)
- Performance optimization

