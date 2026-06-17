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

      <section className="border-4 border-espresso bg-vanilla p-6 shadow-[6px_6px_0_0] shadow-espresso">
        <h1 className="font-display text-2xl text-espresso">Hallo! 🍰</h1>
        {auth?.customer ? (
          <p className="mt-2 font-pixel text-sm text-espresso/70">
            Eingeloggt als {auth.customer.email}
          </p>
        ) : null}
        <p className="mt-3 text-espresso/80">{message}</p>
        <p className="mt-6 text-sm text-espresso/60">
          Dein Bestell-Dashboard entsteht hier in Phase 4. 🚧
        </p>
      </section>
    </>
  );
}
