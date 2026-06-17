import { Head } from "@inertiajs/react";
import FigureIcon from "@/components/FigureIcon";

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

      <div className="mx-auto flex max-w-md flex-col items-center text-center">
        <FigureIcon
          hair="#4dabf7"
          dress="#94d82d"
          base="#9775fa"
          className="h-[80px] w-[68px] [animation:bob_1.6s_ease-in-out_infinite]"
        />
        <div className="card mt-4 w-full rounded-3xl p-7">
          <h1 className="font-display text-2xl">{t.title}</h1>
          <p className="mt-2 text-muted">{t.body}</p>
        </div>
      </div>
    </>
  );
}
