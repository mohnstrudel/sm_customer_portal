require "rails_helper"

RSpec.describe "Conversations", type: :request do
  before do
    token = MagicLinkToken.issue!(email: "kunde@example.com", order_number: "SM-1001")
    get magic_link_verify_path(token: token.token)
  end

  it "renders the chat and opens an active conversation" do
    expect { get conversations_path }.to change(Conversation, :count).by(1)
    expect(response).to have_http_status(:ok)
  end

  it "starts a new chat, keeping exactly one active" do
    get conversations_path
    expect { post conversations_path }.to change(Conversation, :count).by(1)
    expect(Customer.find_by(email: "kunde@example.com").conversations.active.count).to eq(1)
  end

  it "posts a message and stores the user + bot reply" do
    get conversations_path
    conversation = Conversation.last

    expect do
      post conversation_messages_path(conversation), params: { content: "Hallo" }
    end.to change { conversation.messages.count }.by(2)

    expect(conversation.messages.order(:created_at).last.role).to eq("assistant")
  end

  it "rejects posting to an archived conversation" do
    get conversations_path
    conversation = Conversation.last
    conversation.archive!

    expect do
      post conversation_messages_path(conversation), params: { content: "Hallo" }
    end.not_to change(Message, :count)
  end
end
