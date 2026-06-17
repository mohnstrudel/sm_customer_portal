import { Head, useForm } from "@inertiajs/react";
import type { FormEvent } from "react";

type Props = {
  orders: string[];
  create_path: string;
  t: {
    title: string;
    subtitle: string;
    subject: string;
    order: string;
    order_none: string;
    message: string;
    send: string;
  };
};

export default function SupportEmail({ orders, create_path, t }: Props) {
  const form = useForm({ subject: "", order_ref: "", message: "" });

  function submit(event: FormEvent) {
    event.preventDefault();
    form.post(create_path, { onSuccess: () => form.reset() });
  }

  return (
    <>
      <Head title={t.title} />

      <div className="mx-auto max-w-xl">
        <h1 className="font-display text-2xl">{t.title}</h1>
        <p className="mt-1 text-muted">{t.subtitle}</p>

        <form onSubmit={submit} className="card mt-6 flex flex-col gap-4 rounded-3xl">
          <div>
            <label className="label-eyebrow">{t.subject}</label>
            <input className="input" value={form.data.subject} onChange={(e) => form.setData("subject", e.target.value)} />
          </div>

          <div>
            <label className="label-eyebrow">{t.order}</label>
            <select className="input" value={form.data.order_ref} onChange={(e) => form.setData("order_ref", e.target.value)}>
              <option value="">{t.order_none}</option>
              {orders.map((id) => (
                <option key={id} value={id}>
                  #{id}
                </option>
              ))}
            </select>
          </div>

          <div>
            <label className="label-eyebrow">{t.message}</label>
            <textarea className="input" rows={6} value={form.data.message} onChange={(e) => form.setData("message", e.target.value)} />
          </div>

          <button type="submit" disabled={form.processing} className="btn btn-primary w-fit">
            {t.send}
          </button>
        </form>
      </div>
    </>
  );
}
