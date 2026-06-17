import { Head, useForm } from "@inertiajs/react";
import type { FormEvent } from "react";

type AdminLoginProps = { create_path: string };

export default function AdminLogin({ create_path }: AdminLoginProps) {
  const form = useForm({ email: "", password: "" });

  function submit(event: FormEvent) {
    event.preventDefault();
    form.post(create_path);
  }

  const field = "border-2 border-cream/30 bg-cocoa px-3 py-2 outline-none focus:border-strawberry";

  return (
    <>
      <Head title="Admin Login" />
      <section className="mx-auto max-w-sm border-2 border-cream/30 bg-espresso p-6">
        <h1 className="font-display text-lg">Admin Login</h1>
        <form onSubmit={submit} className="mt-4 flex flex-col gap-3">
          <input
            type="email"
            placeholder="E-Mail"
            value={form.data.email}
            onChange={(e) => form.setData("email", e.target.value)}
            className={field}
          />
          <input
            type="password"
            placeholder="Passwort"
            value={form.data.password}
            onChange={(e) => form.setData("password", e.target.value)}
            className={field}
          />
          <button
            type="submit"
            disabled={form.processing}
            className="cursor-pointer border-2 border-cream/40 bg-strawberry px-4 py-2 text-cream disabled:opacity-60"
          >
            Anmelden
          </button>
        </form>
      </section>
    </>
  );
}
