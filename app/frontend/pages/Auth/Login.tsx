import { Head, useForm } from "@inertiajs/react";
import type { FormEvent } from "react";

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

      <section className="mx-auto max-w-md border-4 border-espresso bg-vanilla p-6 shadow-[6px_6px_0_0] shadow-espresso">
        <h1 className="font-display text-xl text-espresso">{t.title}</h1>
        <p className="mt-2 text-sm text-espresso/70">{t.hint}</p>

        <form onSubmit={submit} className="mt-6 flex flex-col gap-4">
          <label className="flex flex-col gap-1 font-pixel text-sm">
            {t.order_number}
            <input
              type="text"
              value={form.data.order_number}
              onChange={(event) => form.setData("order_number", event.target.value)}
              autoComplete="off"
              className="border-2 border-espresso bg-cream px-3 py-2 outline-none focus:border-strawberry"
            />
          </label>

          <label className="flex flex-col gap-1 font-pixel text-sm">
            {t.email}
            <input
              type="email"
              value={form.data.email}
              onChange={(event) => form.setData("email", event.target.value)}
              autoComplete="email"
              className="border-2 border-espresso bg-cream px-3 py-2 outline-none focus:border-strawberry"
            />
          </label>

          <button
            type="submit"
            disabled={form.processing}
            className="mt-2 cursor-pointer border-2 border-espresso bg-strawberry px-4 py-2 font-pixel text-vanilla shadow-[4px_4px_0_0] shadow-espresso active:translate-x-[2px] active:translate-y-[2px] active:shadow-none disabled:opacity-60"
          >
            {t.submit}
          </button>
        </form>
      </section>
    </>
  );
}
