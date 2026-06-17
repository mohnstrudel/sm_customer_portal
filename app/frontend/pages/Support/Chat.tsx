import { Head, Link, router, useForm } from "@inertiajs/react";
import { useEffect, useRef, useState, type FormEvent } from "react";
import FigureIcon from "@/components/FigureIcon";

type ConversationSummary = {
  id: number;
  title: string;
  meta: string;
  archived: boolean;
  active: boolean;
  path: string;
};
type Message = { id: number; role: string; content: string };
type Labels = {
  title: string;
  conversations: string;
  placeholder: string;
  send: string;
  online: string;
  new: string;
  archived: string;
  empty: string;
};
type Props = {
  conversations: ConversationSummary[];
  can_post: boolean;
  messages: Message[];
  send_path: string;
  new_path: string;
  t: Labels;
};

export default function SupportChat({ conversations, can_post, messages, send_path, new_path, t }: Props) {
  const form = useForm({ content: "" });
  const threadRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    threadRef.current?.scrollTo({ top: threadRef.current.scrollHeight });
  }, [messages.length]);

  function submit(event: FormEvent) {
    event.preventDefault();
    if (!form.data.content.trim()) return;
    form.post(send_path, { preserveScroll: true, onSuccess: () => form.reset("content") });
  }

  const lastAssistantId = [...messages].reverse().find((m) => m.role === "assistant")?.id ?? null;

  return (
    <>
      <Head title={t.title} />
      <h1 className="mb-5 font-display text-2xl">{t.title}</h1>

      <div className="grid items-start gap-5 [grid-template-columns:1fr] md:[grid-template-columns:250px_minmax(0,1fr)]">
        <div className="panel">
          <div className="panel-head flex items-center justify-between">
            <span className="eyebrow">{t.conversations}</span>
            <button onClick={() => router.post(new_path)} className="cursor-pointer text-xs font-semibold text-blue">
              + {t.new}
            </button>
          </div>
          <div className="flex flex-col gap-2 p-3">
            {conversations.map((c) => (
              <Link
                key={c.id}
                href={c.path}
                className={`block rounded-xl border-2 px-3 py-2.5 no-underline ${c.active ? "border-pink" : "border-border"} ${c.archived ? "opacity-65" : ""}`}
                style={{ background: c.active ? "#fff0f5" : "#ffffff" }}
              >
                <div className="font-display text-sm font-medium text-ink">{c.title}</div>
                <div className="mt-0.5 text-xs text-faint">{c.meta}</div>
              </Link>
            ))}
          </div>
        </div>

        <div className="panel flex flex-col" style={{ height: 560 }}>
          <div className="panel-head flex items-center gap-2.5">
            <FigureIcon className="h-8 w-7" />
            <span className="font-display font-medium">Handsome Cake</span>
            <span className="ml-auto flex items-center gap-1.5 text-xs font-semibold" style={{ color: "#5c8a0e" }}>
              <span className="inline-block h-2 w-2 rounded-full" style={{ background: "#94d82d" }} />
              {t.online}
            </span>
          </div>

          <div ref={threadRef} className="flex flex-1 flex-col gap-4 overflow-y-auto p-4" style={{ background: "#fbf7f0" }}>
            {messages.length === 0 ? <p className="m-auto text-sm text-faint">{t.empty}</p> : null}
            {messages.map((m) => (
              <ChatBubble key={m.id} message={m} typewriter={m.id === lastAssistantId} />
            ))}
          </div>

          {can_post ? (
            <form onSubmit={submit} className="flex gap-2.5 border-t border-divider p-3.5">
              <input
                value={form.data.content}
                onChange={(e) => form.setData("content", e.target.value)}
                placeholder={t.placeholder}
                autoComplete="off"
                className="input flex-1"
              />
              <button type="submit" disabled={form.processing} className="btn btn-primary">
                {t.send}
              </button>
            </form>
          ) : (
            <div className="border-t border-divider p-3.5 text-center text-sm text-faint">{t.archived}</div>
          )}
        </div>
      </div>
    </>
  );
}

function ChatBubble({ message, typewriter }: { message: Message; typewriter: boolean }) {
  const mine = message.role === "user";
  const reduced =
    typeof window !== "undefined" && window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
  const animate = typewriter && !mine && !reduced;
  const [len, setLen] = useState(animate ? 0 : message.content.length);

  useEffect(() => {
    if (!animate) {
      setLen(message.content.length);
      return;
    }
    setLen(0);
    const id = setInterval(() => {
      setLen((l) => {
        if (l >= message.content.length) {
          clearInterval(id);
          return l;
        }
        return l + 1;
      });
    }, 18);
    return () => clearInterval(id);
  }, [message.id, message.content, animate]);

  const typing = len < message.content.length;

  return (
    <div className={`flex gap-2.5 ${mine ? "justify-end" : "justify-start"}`}>
      {!mine ? <FigureIcon className="h-8 w-7 flex-none self-end" /> : null}
      <div
        className="max-w-[72%] px-3.5 py-3 text-[15px] leading-relaxed"
        style={{
          background: mine ? "#4c6ef5" : "#ffffff",
          color: mine ? "#ffffff" : "#2b2440",
          border: mine ? "none" : "1px solid #ece3d6",
          borderRadius: mine ? "16px 16px 4px 16px" : "16px 16px 16px 4px",
          boxShadow: "0 6px 18px -10px rgba(43,36,64,.3)",
        }}
      >
        {message.content.slice(0, len)}
        {typing ? (
          <span
            className="ml-0.5 inline-block h-4 w-0.5 align-[-3px] [animation:caret_.8s_steps(1)_infinite]"
            style={{ background: "#2b2440" }}
          />
        ) : null}
      </div>
    </div>
  );
}
