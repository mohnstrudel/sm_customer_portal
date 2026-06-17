require "rails_helper"

RSpec.describe Support::ArchiveStaleConversationsJob do
  it "archives conversations open for more than a week, leaving fresh ones active" do
    stale = create(:conversation)
    stale.update_column(:created_at, 8.days.ago)
    fresh = create(:conversation, customer: create(:customer))

    described_class.new.perform

    expect(stale.reload).to be_archived
    expect(fresh.reload).to be_active
  end
end
