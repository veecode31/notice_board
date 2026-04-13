puts "Clearing old notices..."
Notice.destroy_all

puts "Seeding notices..."

Notice.create!([
  {
    title: "Welcome to the Notice Board!",
    body: "This is your community space to post announcements, events, and job openings. Keep it respectful and relevant.",
    author_name: "Admin",
    category: "General",
    pinned: true
  },
  {
    title: "Annual Tech Meetup – May 10th",
    body: "Join us for our annual technology meetup at the city library. Talks on Rails, AI tooling, and open source. Free entry, register at the door.",
    author_name: "Priya Sharma",
    category: "Event",
    pinned: true
  },
  {
    title: "Looking for a Ruby on Rails Intern",
    body: "We are a Mumbai-based startup hiring Rails interns for a 3-month paid program. Must know basic Ruby and Git. Email jobs@example.com to apply.",
    author_name: "TechCo HR",
    category: "Job",
    pinned: false
  },
  {
    title: "Free Yoga Classes Every Sunday",
    body: "Community yoga sessions at Shivaji Park every Sunday at 7 AM. Bring your own mat. All skill levels welcome.",
    author_name: "Wellness Club",
    category: "Event",
    pinned: false
  },
  {
    title: "Lost: Black Umbrella near Gate 3",
    body: "I left my black umbrella near Gate 3 on Tuesday afternoon. If found please contact me at 9876543210. Thank you!",
    author_name: "Rahul Mehta",
    category: "Other",
    pinned: false
  },
  {
    title: "Maintenance: Water Supply Cut on Friday",
    body: "Please note there will be no water supply between 10 AM and 2 PM this Friday due to pipeline maintenance work.",
    author_name: "Society Manager",
    category: "General",
    pinned: false
  }
])

puts "✅ Seeded #{Notice.count} notices."