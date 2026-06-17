require "rails_helper"

RSpec.describe Customer do
  it { is_expected.to validate_presence_of(:email) }
  it { is_expected.to have_many(:sessions).dependent(:destroy) }

  it "normalizes email to stripped lowercase" do
    customer = Customer.create!(email: "  Kunde@Example.COM ")
    expect(customer.email).to eq("kunde@example.com")
  end

  it "treats emails case-insensitively for uniqueness" do
    Customer.create!(email: "kunde@example.com")
    duplicate = Customer.new(email: "KUNDE@EXAMPLE.COM")
    expect(duplicate).not_to be_valid
  end

  describe ".find_or_create_for_email!" do
    it "creates once and reuses afterwards regardless of casing" do
      a = Customer.find_or_create_for_email!("Kunde@Example.com")
      b = Customer.find_or_create_for_email!("kunde@example.com ")
      expect(a).to eq(b)
      expect(Customer.count).to eq(1)
    end
  end
end
