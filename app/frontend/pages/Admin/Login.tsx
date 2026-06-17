import { Head, useForm } from "@inertiajs/react";
import type { FormEvent } from "react";

type AdminLoginProps = { create_path: string };

export default function AdminLogin({ create_path }: AdminLoginProps) {
  const form = useForm({ email: "", password: "" });

  function submit(event: FormEvent) {
    event.preventDefault();
    form.post(create_path);
  }

  return (
    <>
      <Head title="Admin Login" />
      <div className="mx-auto max-w-sm">
        <div className="card rounded-3xl p-7">
          <h1 className="font-display text-xl">Admin Login</h1>
          <form onSubmit={submit} className="mt-4">
            <label className="label-eyebrow">E-Mail</label>
            <input
              type="email"
              value={form.data.email}
              onChange={(e) => form.setData("email", e.target.value)}
              className="input mb-4"
            />
            <label className="label-eyebrow">Passwort</label>
            <input
              type="password"
              value={form.data.password}
              onChange={(e) => form.setData("password", e.target.value)}
              className="input mb-6"
            />
            <button type="submit" disabled={form.processing} className="btn btn-primary btn-block">
              Anmelden
            </button>
          </form>
        </div>
      </div>
    </>
  );
}
