require "rails_helper"

RSpec.describe AdminUser do
  it { is_expected.to validate_presence_of(:email) }

  it "authenticates with the correct password only" do
    admin = AdminUser.create!(email: "a@example.com", password: "secret123")
    expect(admin.authenticate("secret123")).to be_truthy
    expect(admin.authenticate("nope")).to be(false)
  end

  it "normalizes the email" do
    admin = AdminUser.create!(email: "  A@Example.COM ", password: "secret123")
    expect(admin.email).to eq("a@example.com")
  end
end
