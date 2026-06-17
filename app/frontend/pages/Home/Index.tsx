import { Head, usePage } from "@inertiajs/react";

type HomeIndexProps = {
  message: string;
};

type SharedProps = {
  auth?: { customer: { email: string } | null };
};

export default function HomeIndex({ message }: HomeIndexProps) {
  const { auth } = usePage().props as SharedProps;

  return (
    <>
      <Head title="Dashboard" />

      <section className="card">
        <h1 className="font-display text-3xl">Hallo! 🍰</h1>
        {auth?.customer ? (
          <p className="mt-1 text-sm text-muted">Eingeloggt als {auth.customer.email}</p>
        ) : null}
        <p className="mt-3 text-muted">{message}</p>
        <p className="mt-6 text-sm text-faint">Dein Bestell-Dashboard entsteht hier in Phase 4. 🚧</p>
      </section>
    </>
  );
}
