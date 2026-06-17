class MessagesController < ApplicationController
  def create
    conversation = current_customer.conversations.find(params[:conversation_id])
    content = params[:content].to_s.strip

    return redirect_to conversation_path(conversation) if conversation.archived? || content.blank?

    conversation.messages.create!(role: "user", content:)
    reply = Support::Bot.reply(conversation:, customer: current_customer)
    conversation.messages.create!(role: "assistant", content: reply)
    conversation.touch

    redirect_to conversation_path(conversation)
  end
end
