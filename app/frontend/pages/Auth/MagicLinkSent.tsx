import { Head } from "@inertiajs/react";

type MagicLinkSentProps = {
  t: {
    title: string;
    body: string;
  };
};

export default function MagicLinkSent({ t }: MagicLinkSentProps) {
  return (
    <>
      <Head title={t.title} />

      <section className="mx-auto max-w-md border-4 border-espresso bg-vanilla p-6 text-center shadow-[6px_6px_0_0] shadow-espresso">
        <div className="text-4xl" aria-hidden="true">
          📬
        </div>
        <h1 className="mt-3 font-display text-xl text-espresso">{t.title}</h1>
        <p className="mt-2 text-espresso/80">{t.body}</p>
      </section>
    </>
  );
}
