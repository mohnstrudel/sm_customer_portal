import { Head, useForm } from "@inertiajs/react";
import type { FormEvent } from "react";
import FigureIcon from "@/components/FigureIcon";

type LoginProps = {
  magic_link_path: string;
  t: {
    title: string;
    order_number: string;
    email: string;
    submit: string;
    hint: string;
  };
};

export default function Login({ magic_link_path, t }: LoginProps) {
  const form = useForm({ order_number: "", email: "" });

  function submit(event: FormEvent) {
    event.preventDefault();
    form.post(magic_link_path);
  }

  return (
    <>
      <Head title={t.title} />

      <div className="mx-auto max-w-md">
        <div className="mb-6 flex flex-col items-center">
          <FigureIcon className="h-[92px] w-[78px] [animation:bob_1.6s_ease-in-out_infinite]" />
          <h1 className="mt-3.5 font-display text-3xl">{t.title}</h1>
          <p className="mt-1 text-center text-muted">{t.hint}</p>
        </div>

        <div className="card rounded-3xl p-7">
          <form onSubmit={submit}>
            <label className="label-eyebrow">{t.order_number}</label>
            <input
              type="text"
              value={form.data.order_number}
              onChange={(e) => form.setData("order_number", e.target.value)}
              autoComplete="off"
              className="input mb-4"
            />

            <label className="label-eyebrow">{t.email}</label>
            <input
              type="email"
              value={form.data.email}
              onChange={(e) => form.setData("email", e.target.value)}
              autoComplete="email"
              className="input mb-6"
            />

            <button type="submit" disabled={form.processing} className="btn btn-primary btn-block text-lg">
              {t.submit}
            </button>
          </form>
        </div>
      </div>
    </>
  );
}
