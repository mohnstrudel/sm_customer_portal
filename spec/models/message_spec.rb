require "rails_helper"

RSpec.describe Message do
  it "requires content" do
    expect(build(:message, content: "")).not_to be_valid
  end

  it "accepts a message on an active conversation" do
    expect(build(:message)).to be_valid
  end

  it "rejects posting to an archived conversation" do
    conversation = create(:conversation)
    conversation.archive!

    message = build(:message, conversation:)
    expect(message).not_to be_valid
    expect(message.errors[:base]).to be_present
  end
end
