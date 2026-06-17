import { Head } from "@inertiajs/react";

type HomeIndexProps = {
  message: string;
};

export default function HomeIndex({ message }: HomeIndexProps) {
  return (
    <>
      <Head title="Willkommen" />

      <section className="border-4 border-espresso bg-vanilla p-6 shadow-[6px_6px_0_0] shadow-espresso">
        <h1 className="font-display text-2xl text-espresso">Willkommen! 🍰</h1>
        <p className="mt-3 text-espresso/80">{message}</p>

        <button
          type="button"
          className="mt-6 cursor-pointer border-2 border-espresso bg-strawberry px-4 py-2 font-pixel text-vanilla shadow-[4px_4px_0_0] shadow-espresso transition-none active:translate-x-[2px] active:translate-y-[2px] active:shadow-none"
        >
          PRESS START
        </button>
      </section>
    </>
  );
}
