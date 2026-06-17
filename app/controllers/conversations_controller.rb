class ConversationsController < ApplicationController
  def index
    render_chat(Conversation.current_for(current_customer))
  end

  def show
    render_chat(current_customer.conversations.find(params[:id]))
  end

  def create
    conversation = Conversation.start_new_for(current_customer)
    redirect_to conversation_path(conversation)
  end

  private

  def render_chat(conversation)
    render inertia: "Support/Chat", props: {
      conversations: current_customer.conversations.recent.map { |c| conversation_summary(c, conversation) },
      can_post: conversation.active?,
      messages: conversation.messages.order(:created_at).map { |m| { id: m.id, role: m.role, content: m.content } },
      send_path: conversation_messages_path(conversation),
      new_path: conversations_path,
      t: chat_labels,
    }
  end

  def conversation_summary(conversation, active)
    first_user = conversation.messages.where(role: "user").order(:created_at).first
    {
      id: conversation.id,
      title: first_user&.content&.truncate(34) || t("chat.new"),
      meta: [conversation.created_at.strftime("%d.%m.%Y"), (conversation.archived? ? t("chat.archived_short") : nil)].compact.join(" · "),
      archived: conversation.archived?,
      active: conversation.id == active.id,
      path: conversation_path(conversation),
    }
  end

  def chat_labels
    {
      title: t("chat.title"),
      conversations: t("chat.conversations"),
      placeholder: t("chat.placeholder"),
      send: t("chat.send"),
      online: t("chat.online"),
      new: t("chat.new"),
      archived: t("chat.archived"),
      empty: t("chat.empty"),
    }
  end
end
