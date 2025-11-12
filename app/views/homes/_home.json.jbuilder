json.extract! home, :id, :address, :state, :num_guests, :available, :owner_id, :date_posted, :date_updated, :price_per_night, :home_type, :created_at, :updated_at
json.url home_url(home, format: :json)
