require "rails_helper"

RSpec.describe StoreMate do
  after { described_class.reset_client! }

  it "wraps the fake client in the read-through cache by default" do
    described_class.reset_client!
    expect(described_class.client).to be_a(StoreMate::Cached)
  end
end
