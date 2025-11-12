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

HOUSE_IMAGES = [
  "https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=800",
  "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800",
  "https://images.unsplash.com/photo-1570129477492-45c003edd2be?w=800",
  "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800",
  "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800",
  "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800",
  "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800",
  "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800",
  "https://images.unsplash.com/photo-1605146769289-440113cc3d00?w=800",
  "https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=800",
  "https://images.unsplash.com/photo-1602343168117-bb8ffe3e2e9f?w=800",
  "https://images.unsplash.com/photo-1571939228382-b2f2b585ce15?w=800",
  "https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=800",
  "https://images.unsplash.com/photo-1588880331179-bc9b93a8cb5e?w=800",
  "https://images.unsplash.com/photo-1576941089067-2de3c901e126?w=800",
  "https://images.unsplash.com/photo-1583608205776-bfd35f0d9f83?w=800",
  "https://images.unsplash.com/photo-1598228723793-52759bba239c?w=800",
  "https://images.unsplash.com/photo-1599809275671-b5942cabc7a2?w=800",
  "https://images.unsplash.com/photo-1591474200742-8e512e6f98f8?w=800",
  "https://images.unsplash.com/photo-1585128903994-0f6c91eb2d05?w=800"
]

homes = Home.create!([
  # California homes (4)
  {
    address: "123 Sandy Toes Lane, Malibu",
    state: "CA",
    num_guests: 8,
    available: true,
    date_posted: 2.months.ago,
    owner: users[0],
    image_url: HOUSE_IMAGES[0],
    home_type: :villa,
    price_per_night: 450
  },
  {
    address: "456 Treehouse Circle, Big Sur",
    state: "CA",
    num_guests: 4,
    available: true,
    date_posted: 1.month.ago,
    owner: users[1],
    image_url: HOUSE_IMAGES[1],
    home_type: :cottage,
    price_per_night: 275
  },
  {
    address: "789 Lighthouse Point, Half Moon Bay",
    state: "CA",
    num_guests: 6,
    available: false,
    date_posted: 3.weeks.ago,
    owner: users[2],
    image_url: HOUSE_IMAGES[2],
    home_type: :house,
    price_per_night: 350
  },
  {
    address: "321 Barrel Boulevard, Napa Valley",
    state: "CA",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[0],
    image_url: HOUSE_IMAGES[3],
    home_type: :cottage,
    price_per_night: 200
  },

  # Oregon homes (4)
  {
    address: "42 Shire Way, Bend",
    state: "OR",
    num_guests: 3,
    available: true,
    date_posted: 2.months.ago,
    owner: users[1],
    image_url: HOUSE_IMAGES[4],
    home_type: :cottage,
    price_per_night: 180
  },
  {
    address: "88 Retro Route, Portland",
    state: "OR",
    num_guests: 5,
    available: true,
    date_posted: 5.weeks.ago,
    owner: users[3],
    image_url: HOUSE_IMAGES[5],
    home_type: :house,
    price_per_night: 225
  },
  {
    address: "1001 Clouds Peak, Mount Hood",
    state: "OR",
    num_guests: 2,
    available: false,
    date_posted: 4.days.ago,
    owner: users[2],
    image_url: HOUSE_IMAGES[6],
    home_type: :cabin,
    price_per_night: 160
  },
  {
    address: "777 Fungi Forest Road, Eugene",
    state: "OR",
    num_guests: 6,
    available: true,
    date_posted: 2.weeks.ago,
    owner: users[4],
    image_url: HOUSE_IMAGES[7],
    home_type: :house,
    price_per_night: 240
  },

  # Washington homes (4)
  {
    address: "99 Floating Dreams Drive, Seattle",
    state: "WA",
    num_guests: 10,
    available: true,
    date_posted: 1.month.ago,
    owner: users[3],
    image_url: HOUSE_IMAGES[8],
    home_type: :houseboat,
    price_per_night: 400
  },
  {
    address: "555 Ferry Tale Lane, Puget Sound",
    state: "WA",
    num_guests: 8,
    available: false,
    date_posted: 3.months.ago,
    owner: users[1],
    image_url: HOUSE_IMAGES[9],
    home_type: :house,
    price_per_night: 380
  },
  {
    address: "222 Espresso Alley, Olympia",
    state: "WA",
    num_guests: 4,
    available: true,
    date_posted: 2.days.ago,
    owner: users[0],
    image_url: HOUSE_IMAGES[10],
    home_type: :loft,
    price_per_night: 175
  },
  {
    address: "888 Bubble Boulevard, Spokane",
    state: "WA",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[2],
    image_url: HOUSE_IMAGES[11],
    home_type: :apartment,
    price_per_night: 120
  },

  # Hawaii homes (4)
  {
    address: "1 Lava View Terrace, Big Island",
    state: "HI",
    num_guests: 7,
    available: true,
    date_posted: 6.weeks.ago,
    owner: users[4],
    image_url: HOUSE_IMAGES[12],
    home_type: :villa,
    price_per_night: 420
  },
  {
    address: "444 Shaka Shack Street, Maui",
    state: "HI",
    num_guests: 3,
    available: true,
    date_posted: 3.days.ago,
    owner: users[1],
    image_url: HOUSE_IMAGES[13],
    home_type: :bungalow,
    price_per_night: 280
  },
  {
    address: "369 Tiki Canopy Circle, Kauai",
    state: "HI",
    num_guests: 5,
    available: false,
    date_posted: 2.months.ago,
    owner: users[3],
    image_url: HOUSE_IMAGES[14],
    home_type: :bungalow,
    price_per_night: 320
  },
  {
    address: "101 Underground Paradise Path, Hilo",
    state: "HI",
    num_guests: 4,
    available: true,
    date_posted: 1.month.ago,
    owner: users[0],
    image_url: HOUSE_IMAGES[15],
    home_type: :house,
    price_per_night: 250
  },

  # Alaska homes (4)
  {
    address: "1 Frozen Palace Plaza, Fairbanks",
    state: "AK",
    num_guests: 6,
    available: true,
    date_posted: 4.months.ago,
    owner: users[2],
    image_url: HOUSE_IMAGES[16],
    home_type: :villa,
    price_per_night: 380
  },
  {
    address: "777 Bear Creek Cabin, Juneau",
    state: "AK",
    num_guests: 10,
    available: false,
    date_posted: 2.weeks.ago,
    owner: users[3],
    image_url: HOUSE_IMAGES[17],
    home_type: :cabin,
    price_per_night: 340
  },
  {
    address: "333 Harbor Boat Berth, Ketchikan",
    state: "AK",
    num_guests: 4,
    available: true,
    date_posted: 5.days.ago,
    owner: users[4],
    image_url: HOUSE_IMAGES[18],
    home_type: :houseboat,
    price_per_night: 290
  },
  {
    address: "999 Northern Lights Lane, Anchorage",
    state: "AK",
    num_guests: 2,
    available: true,
    date_posted: 1.week.ago,
    owner: users[1],
    image_url: HOUSE_IMAGES[19],
    home_type: :apartment,
    price_per_night: 140
  }
])

puts "Created #{homes.length} quirky homes!"

puts "Creating creative and fun reviews..."

Review.create!([
  # Luna reviews (cannot review homes[0], homes[3], homes[10], homes[15] - she owns them)
  {
    author: users[0],
    home: homes[1],
    title: "Literally felt like a hobbit and I'm not mad about it",
    stars: 5,
    description: "The treehouse vibes were immaculate. Woke up to birds chirping, painted some clouds (my specialty), and never wanted to leave. The rope ladder entry was a workout but worth it for the views. 10/10 would hobbit again."
  },
  {
    author: users[0],
    home: homes[8],
    title: "Coffee dreams DO come true",
    stars: 5,
    description: "I counted 47 different ways to brew coffee in this place. FORTY-SEVEN. The espresso machine alone was worth the trip. Also the houseboat gently rocking put me to sleep like a baby. A caffeinated baby."
  },
  {
    author: users[0],
    home: homes[12],
    title: "My inner mermaid was screaming",
    stars: 4,
    description: "Beach access was incredible, sunset views made me cry actual tears. Lost one star because I found sand in places sand should never be. Still, would return in a heartbeat to paint more oceanic masterpieces."
  },

  # Reef reviews (cannot review homes[1], homes[4], homes[9], homes[13], homes[19])
  {
    author: users[1],
    home: homes[0],
    title: "Caught the gnarliest sunrise of my LIFE bro",
    stars: 5,
    description: "Woke up at 5am to surf and the waves were PUMPING. The outdoor shower situation? Chef's kiss. Had a bonfire on the beach and sang wonderwall to the seals. They seemed into it. Cowabunga forever."
  },
  {
    author: users[1],
    home: homes[6],
    title: "Too much altitude, not enough ocean",
    stars: 3,
    description: "Look, the views were sick and the hot tub was righteous, but I need my daily dose of salt water or I get cranky. The mountain vibes were chill but I kept trying to surf down the slopes. My bad."
  },
  {
    author: users[1],
    home: homes[16],
    title: "DUDE. THE BEARS.",
    stars: 4,
    description: "Saw three bears, two moose, and what I think was Bigfoot but my buddy says it was just a tall tree. Either way, this cabin is the real deal. Lost a star because no surfing opportunities but the fishing was rad."
  },

  # Zephyr reviews (cannot review homes[2], homes[6], homes[11], homes[17])
  {
    author: users[2],
    home: homes[0],
    title: "Stable connection, unstable emotional response to beauty",
    stars: 5,
    description: "As someone who lives and breathes disruption, I was NOT prepared to be disrupted by nature. The fiber optic wifi meant I could work from the deck while dolphins photobombed my Zoom calls. Revolutionary experience. Pivoting my entire life now."
  },
  {
    author: users[2],
    home: homes[5],
    title: "Peak Portland: tiny house, big feelings",
    stars: 5,
    description: "This place had more craft beer in the fridge than a hipster's dream. The record player, the vintage typewriter, the kombucha on tap - it's like someone read my LinkedIn bio and built a house around it. Synergy achieved."
  },
  {
    author: users[2],
    home: homes[14],
    title: "My chakras are SO aligned right now",
    stars: 4,
    description: "The lava views were literally fire (pun intended). Meditated at sunrise, coded a new app at sunset, accidentally invented a new programming language at midnight. Only giving 4 stars because the wifi had a 2-second lag. Unacceptable in 2024."
  },

  # Buzz reviews (cannot review homes[5], homes[8], homes[14], homes[16])
  {
    author: users[3],
    home: homes[2],
    title: "ONE SMALL STEP FOR MAN",
    stars: 5,
    description: "The lighthouse reminded me of a rocket ship and I spent three days pretending to do EVA walks on the beach. The telescope on the roof deck is LEGIT - saw Saturn's rings and shed a single patriotic tear. Houston, we have NO problems here."
  },
  {
    author: users[3],
    home: homes[7],
    title: "Mushrooms everywhere (the legal kind)",
    stars: 4,
    description: "Eugene lives up to its reputation. The fungi foraging guide was clutch, and I made the best mushroom risotto of my life. The hot tub under the stars made me feel like I was in space. Almost. Nothing beats actual space but this was close."
  },
  {
    author: users[3],
    home: homes[18],
    title: "Zero gravity, maximum coziness",
    stars: 5,
    description: "This harbor boat was basically a submarine for my imagination. Rocked to sleep by the waves, woke up to otters doing their morning routine. The night sky in Alaska is what Earth looks like from the ISS. Mind = blown. Would launch again."
  },

  # Marina reviews (cannot review homes[7], homes[12], homes[18])
  {
    author: users[4],
    home: homes[1],
    title: "Finally, a place that understands my aesthetic",
    stars: 5,
    description: "As a professional mermaid, I have STANDARDS. This treehouse exceeded them all. The rope hammock felt like floating in water, and the outdoor shower was basically a waterfall. Practiced my tail flips off the deck. Neighbors were confused but supportive."
  },
  {
    author: users[4],
    home: homes[3],
    title: "Wine + Whimsy = Win",
    stars: 5,
    description: "This barrel-shaped tiny home in wine country is what dreams are made of. Sipped pinot noir in the outdoor tub while watching hot air balloons at sunset. Felt fancy AND feral. The vineyard owner gave me free samples. I may never leave Napa."
  },
  {
    author: users[4],
    home: homes[11],
    title: "10/10 would freeze again",
    stars: 5,
    description: "The ice palace was EVERYTHING. Glass igloo dome, heated floors, Northern Lights visible from the bed. I did synchronized swimming moves in the snow (don't ask). The hot springs nearby were perfect for my aquatic soul. Alaska gets me."
  },
  {
    author: users[4],
    home: homes[19],
    title: "Best. Boat. Stay. EVER.",
    stars: 5,
    description: "Okay so technically I'm supposed to be IN the ocean not ON it but I'll make an exception. This harbor boat was adorable, cozy, and had a hot tub on the deck. HOT TUB. ON A BOAT. I performed my full mermaid show for passing kayakers. Standing ovation."
  },

  # Additional reviews to give more homes multiple ratings
  {
    author: users[2],
    home: homes[1],
    title: "Coded my best app in a tree",
    stars: 3,
    description: "The wifi was decent but the squirrels kept stealing my snacks. Also, working on a laptop in a hammock sounds romantic until you actually try it. My neck hurts but my soul is refreshed. Mixed feelings."
  },
  {
    author: users[3],
    home: homes[4],
    title: "Shire vibes but make it Oregon",
    stars: 4,
    description: "I expected hobbits, got hipsters. Still charming! The round door was instagram gold and the wood-fired pizza oven in the backyard was clutch. Deducted a star because no second breakfast provided."
  },
  {
    author: users[4],
    home: homes[5],
    title: "Cozy overload in the best way",
    stars: 5,
    description: "This cottage is what cottagecore dreams of becoming when it grows up. The fireplace, the reading nook, the VIBES. I wore a flower crown the entire stay and no one judged me. Peak acceptance."
  },
  {
    author: users[0],
    home: homes[5],
    title: "Quirky doesn't even begin to cover it",
    stars: 4,
    description: "Found a ukulele, a typewriter, and three different varieties of artisanal pickles. The wallpaper had geometric patterns that made me question reality. Loved every weird second of it."
  },
  {
    author: users[1],
    home: homes[7],
    title: "Forest therapy is REAL",
    stars: 5,
    description: "Bro I'm a beach guy but this forest house converted me. The mushroom hunting, the moss everywhere, the constant drizzle - it was like living in a nature documentary. The outdoor shower was COLD but invigorating."
  },
  {
    author: users[2],
    home: homes[8],
    title: "Houseboats are the future of remote work",
    stars: 4,
    description: "My startup is now pivoting to floating offices. The rocking motion increased my productivity by 47%. Also spotted a seal during standup. Team morale has never been higher. Minor seasickness but worth it."
  },
  {
    author: users[0],
    home: homes[9],
    title: "Ferry tale indeed!",
    stars: 3,
    description: "Gorgeous views, but the ferry horn went off every 2 hours and scared me every single time. Also the seagulls here are FEARLESS. One stole my entire sandwich. Still pretty though."
  },
  {
    author: users[3],
    home: homes[9],
    title: "Maritime paradise with noisy neighbors",
    stars: 4,
    description: "The ferry schedule became my new clock. 6am horn? Time for coffee. Noon horn? Lunch break. The sunsets over Puget Sound were worth the noise pollution. Saw orcas from the deck. ORCAS."
  },
  {
    author: users[4],
    home: homes[9],
    title: "Water views for DAYS",
    stars: 5,
    description: "As a professional mermaid, I rate this 5 tail flips out of 5. The ferry watching became my favorite pastime. Named all the boats. Made friends with a harbor seal. This is my happy place now."
  },
  {
    author: users[1],
    home: homes[10],
    title: "Espresso Alley is not lying",
    stars: 4,
    description: "There are SEVEN coffee shops within walking distance. SEVEN. I tried them all in one day and achieved enlightenment. The loft itself was dope - exposed brick, high ceilings, great natural light. Very industrial chic."
  },
  {
    author: users[2],
    home: homes[10],
    title: "Peak PNW energy",
    stars: 5,
    description: "This loft has more personality than most people I know. The Edison bulbs, the reclaimed wood, the indie coffee table books - it's like Portlandia and Seattle had a baby. My aesthetic is complete."
  },
  {
    author: users[0],
    home: homes[11],
    title: "Minimalist bubble magic",
    stars: 3,
    description: "The geodesic dome was COOL but also kinda echo-y. Every time I sneezed it sounded like a symphony. The minimalist vibe was calming though. I painted some of my best cloud studies here."
  },
  {
    author: users[3],
    home: homes[13],
    title: "Shaka shack? More like SHAKALAKA!",
    stars: 4,
    description: "This bungalow had surfboards, ukuleles, and pineapple decor for DAYS. Learned to surf (badly), learned to play ukulele (worse), ate 6 pounds of pineapple (perfectly). No regrets."
  },
  {
    author: users[0],
    home: homes[13],
    title: "Aloha state of mind achieved",
    stars: 5,
    description: "The outdoor lanai was my new art studio. Painted hibiscus flowers while drinking mai tais. The trade winds kept me cool. Found a gecko friend named Gerald. We're tight now."
  },
  {
    author: users[2],
    home: homes[13],
    title: "Island time is the only time",
    stars: 4,
    description: "My productivity dropped to zero and I've never been happier. The hammock, the ocean breeze, the complete lack of urgency - this is what disruption SHOULD feel like. Mahalo forever."
  },
  {
    author: users[1],
    home: homes[14],
    title: "Tiki vibes on maximum",
    stars: 3,
    description: "The canopy bed situation was super dreamy but there were SO MANY ROOSTERS. Like an alarming number of roosters. They started crowing at 4am. FOUR. AM. Beautiful place though, just bring earplugs."
  },
  {
    author: users[0],
    home: homes[14],
    title: "Jungle paradise with a side of chaos",
    stars: 5,
    description: "The roosters are part of the charm! Embraced it. Woke up early, hiked to waterfalls, ate fresh papaya, lived my best island life. The outdoor shower under the jungle canopy was life-changing."
  },
  {
    author: users[4],
    home: homes[15],
    title: "Underground paradise is CORRECT",
    stars: 4,
    description: "This partially underground home was like living in a hobbit hole designed by an architect. The skylight, the lava rock walls, the tropical garden - it's earthy luxury. Practiced my mermaid poses in the koi pond."
  },
  {
    author: users[1],
    home: homes[15],
    title: "Surf's up and spirits high",
    stars: 5,
    description: "Dude this place is 10 minutes from the best surf break on the island. The built-in cooler for beer, the outdoor grill, the hammock zone - it's like someone read my diary and built a house. Legendary stay."
  },
  {
    author: users[3],
    home: homes[15],
    title: "Lava rock aesthetics FTW",
    stars: 3,
    description: "Cool architecture but the wifi was spotty. Hard to video chat with mission control when you're in a cave house. The volcano views made up for it though. Saw actual lava glowing at night. Space is cool but lava is cooler."
  },
  {
    author: users[0],
    home: homes[17],
    title: "Bear Creek indeed - saw 4 bears",
    stars: 4,
    description: "The cabin was rustic perfection. Wood stove, bearskin rug (fake, thankfully), mountain views for days. The bears kept visiting the deck. Named them all after impressionist painters. Monet was the friendliest."
  },
  {
    author: users[1],
    home: homes[17],
    title: "Alaska is NOT for surfing",
    stars: 2,
    description: "Look, the cabin was sick and the glacier views were gnarly, but the water is WAY too cold for surfing. Like dangerously cold. Tried it anyway. Lasted 45 seconds. Would not recommend. Cabin gets 5 stars, lack of surf gets 0."
  },
  {
    author: users[4],
    home: homes[17],
    title: "Frozen mermaid vibes",
    stars: 5,
    description: "Okay so I CAN'T swim in this water but the hot springs nearby saved my aquatic soul. The cabin was cozy beyond belief. The Northern Lights show from the deck was better than any underwater light show I've seen. Magical."
  }
])

puts "Created #{Review.count} creative reviews!"
puts "Seed data complete! 🏡"
