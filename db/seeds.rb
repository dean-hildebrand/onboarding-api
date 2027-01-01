# Sample data for development and testing. Safe to run repeatedly with bin/rails db:seed.
# Skipped in production, where db:prepare seeds a newly created database.
return unless Rails.env.local?

# organization => { client => { status:, documents: { kind => days since checked } } }
seeds = {
  "Acme Advisory" => {
    "Jane Cooper" => { status: "active", documents: { "passport" => 10, "proof_of_address" => 12 } },
    "Marcus Lee" => { status: "in_review", documents: { "drivers_license" => 1 } },
    "Priya Shah" => { status: "pending", documents: {} }
  },
  "Northwind Capital" => {
    "Jane Cooper" => { status: "rejected", documents: { "passport" => 45 } },
    # Documents last checked over a year ago.
    "Tomas Novak" => { status: "active", documents: { "passport" => 400, "bank_statement" => 380 } }
  },
  # No clients yet.
  "Empty Org" => {}
}

ActiveRecord::Base.transaction do
  seeds.each do |organization_name, clients|
    organization = Organization.find_or_create_by!(name: organization_name)

    clients.each do |client_name, attributes|
      client = organization.clients.find_or_create_by!(name: client_name) do |c|
        c.status = attributes[:status]
      end

      attributes[:documents].each do |kind, days_ago|
        client.documents.find_or_create_by!(kind: kind) do |d|
          d.checked_at = days_ago.days.ago
        end
      end
    end
  end
end

puts "Database now has #{Organization.count} organizations, #{Client.count} clients, #{Document.count} documents"
