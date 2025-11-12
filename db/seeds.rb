# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
puts "Clearing existing data..."
Home.destroy_all
User.destroy_all

puts "Creating quirky users..."

users = User.create!([
  {
    first_name: "Luna",
    last_name: "Moonbeam",
    email: "luna.paints.clouds@gmail.com"
  },
  {
    first_name: "Reef",
    last_name: "McWaverson",
    email: "hangtenmydude@surfmail.com"
  },
  {
    first_name: "Zephyr",
    last_name: "Codebender",
    email: "zephyr@disrupttheplanet.io"
  },
  {
    first_name: "Buzz",
    last_name: "Starwalker",
    email: "buzz.aldrin.fan@nasa.gov"
  },
  {
    first_name: "Marina",
    last_name: "Splashtail",
    email: "professional.mermaid@ocean.net"
  }
])

puts "Created #{users.length} users!"

puts "Creating quirky homes..."

homes = Home.create!([
  # California homes (4)
  {
    address: "123 Sandy Toes Lane, Malibu",
    state: "CA",
    num_guests: 8,
    available: true,
    date_posted: 2.months.ago,
    owner: users[0]
  },
  {
    address: "456 Treehouse Circle, Big Sur",
    state: "CA",
    num_guests: 4,
    available: true,
    date_posted: 1.month.ago,
    owner: users[1]
  },
  {
    address: "789 Lighthouse Point, Half Moon Bay",
    state: "CA",
    num_guests: 6,
    available: false,
    date_posted: 3.weeks.ago,
    owner: users[2]
  },
  {
    address: "321 Barrel Boulevard, Napa Valley",
    state: "CA",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[0]
  },

  # Oregon homes (4)
  {
    address: "42 Shire Way, Bend",
    state: "OR",
    num_guests: 3,
    available: true,
    date_posted: 2.months.ago,
    owner: users[1]
  },
  {
    address: "88 Retro Route, Portland",
    state: "OR",
    num_guests: 5,
    available: true,
    date_posted: 5.weeks.ago,
    owner: users[3]
  },
  {
    address: "1001 Clouds Peak, Mount Hood",
    state: "OR",
    num_guests: 2,
    available: false,
    date_posted: 4.days.ago,
    owner: users[2]
  },
  {
    address: "777 Fungi Forest Road, Eugene",
    state: "OR",
    num_guests: 6,
    available: true,
    date_posted: 2.weeks.ago,
    owner: users[4]
  },

  # Washington homes (4)
  {
    address: "99 Floating Dreams Drive, Seattle",
    state: "WA",
    num_guests: 10,
    available: true,
    date_posted: 1.month.ago,
    owner: users[3]
  },
  {
    address: "555 Ferry Tale Lane, Puget Sound",
    state: "WA",
    num_guests: 8,
    available: false,
    date_posted: 3.months.ago,
    owner: users[1]
  },
  {
    address: "222 Espresso Alley, Olympia",
    state: "WA",
    num_guests: 4,
    available: true,
    date_posted: 2.days.ago,
    owner: users[0]
  },
  {
    address: "888 Bubble Boulevard, Spokane",
    state: "WA",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[2]
  },

  # Hawaii homes (4)
  {
    address: "1 Lava View Terrace, Big Island",
    state: "HI",
    num_guests: 7,
    available: true,
    date_posted: 6.weeks.ago,
    owner: users[4]
  },
  {
    address: "444 Shaka Shack Street, Maui",
    state: "HI",
    num_guests: 3,
    available: true,
    date_posted: 3.days.ago,
    owner: users[1]
  },
  {
    address: "369 Tiki Canopy Circle, Kauai",
    state: "HI",
    num_guests: 5,
    available: false,
    date_posted: 2.months.ago,
    owner: users[3]
  },
  {
    address: "101 Underground Paradise Path, Hilo",
    state: "HI",
    num_guests: 4,
    available: true,
    date_posted: 1.month.ago,
    owner: users[0]
  },

  # Alaska homes (4)
  {
    address: "1 Frozen Palace Plaza, Fairbanks",
    state: "AK",
    num_guests: 6,
    available: true,
    date_posted: 4.months.ago,
    owner: users[2]
  },
  {
    address: "777 Bear Creek Cabin, Juneau",
    state: "AK",
    num_guests: 10,
    available: false,
    date_posted: 2.weeks.ago,
    owner: users[3]
  },
  {
    address: "333 Harbor Boat Berth, Ketchikan",
    state: "AK",
    num_guests: 4,
    available: true,
    date_posted: 5.days.ago,
    owner: users[4]
  },
  {
    address: "999 Northern Lights Lane, Anchorage",
    state: "AK",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[1]
  }
])

puts "Created #{homes.length} quirky homes!"
puts "Seed data complete! 🏡"
