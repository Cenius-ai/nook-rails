# Nook Seed Data — idempotent, creates demo user + sample data
puts "Seeding database..."

# --- Demo User ---
demo = User.find_or_create_by!(email: "cenius@cenius.ai") do |u|
  u.password = "cenius"
  u.password_confirmation = "cenius"
  u.business_name = "Cenius Creative Studio"
  u.address = "742 Innovation Drive, San Francisco, CA 94107"
  u.phone = "(415) 555-0192"
end
puts "  Demo user: cenius@cenius.ai / cenius"

# --- Additional User ---
alex = User.find_or_create_by!(email: "alex@example.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.business_name = "Alex Rivera Design"
  u.address = "128 Market Street, Austin, TX 78701"
  u.phone = "(512) 555-0347"
end

# --- Clients for demo user ---
clients_data = [
  { name: "Brightline Digital", email: "accounts@brightline.io", phone: "(415) 555-0101", address: "101 Market St, San Francisco, CA 94105" },
  { name: "Meridian Health", email: "billing@meridianhealth.com", phone: "(415) 555-0202", address: "450 Townsend St, San Francisco, CA 94107" },
  { name: "Oak & Stone Co.", email: "hello@oakandstone.co", phone: "(510) 555-0303", address: "2201 Broadway, Oakland, CA 94612" },
  { name: "Nova Labs Inc.", email: "finance@novalabs.io", phone: "(650) 555-0404", address: "800 El Camino Real, Menlo Park, CA 94025" },
  { name: "Riverside Partners", email: "ap@riversidepartners.com", phone: "(408) 555-0505", address: "303 Almaden Blvd, San Jose, CA 95110" },
  { name: "Pacific Ventures", email: "ops@pacificventures.com", phone: "(213) 555-0606", address: "555 Flower St, Los Angeles, CA 90071" },
  { name: "Evergreen Studios", email: "studio@evergreenstudios.com", phone: "(206) 555-0707", address: "410 Pike St, Seattle, WA 98101" },
  { name: "Atlas Consulting", email: "info@atlasconsulting.com", phone: "(503) 555-0808", address: "1120 NW Couch St, Portland, OR 97209" },
]

demo_clients = clients_data.map do |data|
  Client.find_or_create_by!(user: demo, name: data[:name]) do |c|
    c.email = data[:email]
    c.phone = data[:phone]
    c.address = data[:address]
  end
end

# Clients for Alex
alex_client = Client.find_or_create_by!(user: alex, name: "Summit Creative") do |c|
  c.email = "hello@summitcreative.com"
  c.phone = "(917) 555-0400"
  c.address = "75 Varick St, New York, NY 10013"
end

puts "  Clients: #{Client.count}"

# --- Invoices for demo user ---
invoice_seeds = [
  { client: demo_clients[0], number: "INV-0001", issue: Date.current - 45, due: Date.current - 15, status: :paid,
    items: [
      { desc: "Brand identity redesign", qty: 1, price: 4500_00 },
      { desc: "Style guide documentation", qty: 1, price: 1200_00 },
    ],
    notes: "Brand refresh project completed Q1. Includes logo, color palette, and typography system." },
  { client: demo_clients[0], number: "INV-0004", issue: Date.current - 10, due: Date.current + 20, status: :unpaid,
    items: [
      { desc: "Landing page design", qty: 1, price: 2800_00 },
      { desc: "Mobile responsive adjustments", qty: 1, price: 800_00 },
      { desc: "Stock photography curation", qty: 2, price: 150_00 },
    ] },
  { client: demo_clients[1], number: "INV-0002", issue: Date.current - 30, due: Date.current - 5, status: :overdue,
    items: [
      { desc: "UI/UX audit and report", qty: 1, price: 3200_00 },
      { desc: "Accessibility compliance review", qty: 1, price: 1800_00 },
    ],
    notes: "Comprehensive audit of the patient portal. Priority fixes identified for WCAG 2.1 AA compliance." },
  { client: demo_clients[1], number: "INV-0008", issue: Date.current - 3, due: Date.current + 27, status: :unpaid,
    items: [
      { desc: "Dashboard redesign — Phase 1", qty: 1, price: 6000_00 },
    ] },
  { client: demo_clients[2], number: "INV-0003", issue: Date.current - 20, due: Date.current + 10, status: :unpaid,
    items: [
      { desc: "E-commerce product photography", qty: 15, price: 85_00 },
      { desc: "Photo editing and retouching", qty: 15, price: 45_00 },
      { desc: "Web-ready export and optimization", qty: 1, price: 350_00 },
    ] },
  { client: demo_clients[2], number: "INV-0006", issue: Date.current - 40, due: Date.current - 10, status: :paid,
    items: [
      { desc: "Social media template pack", qty: 1, price: 1500_00 },
    ] },
  { client: demo_clients[3], number: "INV-0005", issue: Date.current - 15, due: Date.current + 15, status: :unpaid,
    items: [
      { desc: "Prototype development — MVP", qty: 1, price: 8500_00 },
      { desc: "User testing sessions (remote)", qty: 4, price: 350_00 },
    ],
    notes: "MVP prototype for the Nova analytics platform. Includes interactive Figma prototype and 4 moderated user testing sessions." },
  { client: demo_clients[3], number: "INV-0009", issue: Date.current - 50, due: Date.current - 20, status: :paid,
    items: [
      { desc: "Discovery workshop facilitation", qty: 2, price: 1200_00 },
      { desc: "Research synthesis and report", qty: 1, price: 2200_00 },
    ] },
  { client: demo_clients[4], number: "INV-0007", issue: Date.current - 8, due: Date.current - 3, status: :overdue,
    items: [
      { desc: "Investment pitch deck design", qty: 1, price: 3800_00 },
      { desc: "Investor one-pager", qty: 1, price: 600_00 },
      { desc: "Financial chart redesign", qty: 6, price: 120_00 },
    ] },
  { client: demo_clients[5], number: "INV-0010", issue: Date.current - 2, due: Date.current + 28, status: :unpaid,
    items: [
      { desc: "Annual report layout", qty: 1, price: 5500_00 },
      { desc: "Infographic design series", qty: 5, price: 350_00 },
    ] },
  { client: demo_clients[6], number: "INV-0011", issue: Date.current - 35, due: Date.current - 5, status: :paid,
    items: [
      { desc: "Motion graphics reel", qty: 1, price: 4200_00 },
      { desc: "Sound design and mixing", qty: 1, price: 1800_00 },
    ] },
  { client: demo_clients[7], number: "INV-0012", issue: Date.current - 5, due: Date.current + 25, status: :unpaid,
    items: [
      { desc: "Strategic consulting retainer — Jan", qty: 1, price: 5000_00 },
    ] },
]

invoice_seeds.each do |seed|
  inv = Invoice.find_or_create_by!(user: demo, invoice_number: seed[:number]) do |i|
    i.client = seed[:client]
    i.issue_date = seed[:issue]
    i.due_date = seed[:due]
    i.status = seed[:status]
    i.notes = seed[:notes]
  end

  # Only add line items if the invoice was just created
  if inv.line_items.empty?
    seed[:items].each do |item|
      inv.line_items.create!(
        description: item[:desc],
        quantity: item[:qty],
        unit_price_cents: item[:price]
      )
    end
    # Recompute total
    inv.save!
  end
end

# --- Invoice for Alex ---
alex_inv = Invoice.find_or_create_by!(user: alex, invoice_number: "INV-0001") do |i|
  i.client = alex_client
  i.issue_date = Date.current - 10
  i.due_date = Date.current + 20
  i.status = :unpaid
end
if alex_inv.line_items.empty?
  alex_inv.line_items.create!(description: "Website redesign — Phase 1", quantity: 1, unit_price_cents: 7500_00)
  alex_inv.save!
end

puts "  Invoices: #{Invoice.count}"
puts "  Line Items: #{LineItem.count}"
puts "Seed complete!"
