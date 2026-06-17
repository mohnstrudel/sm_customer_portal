import { Head, Link, router } from "@inertiajs/react";

type Step = {
  id: number;
  position: number;
  visual: string;
  title: string;
  edit_path: string;
  delete_path: string;
};

type Props = { steps: Step[]; new_path: string };

export default function AdminSteps({ steps, new_path }: Props) {
  function destroy(path: string) {
    if (window.confirm("Schritt löschen?")) router.delete(path);
  }

  return (
    <>
      <Head title="Tracking-Schritte" />
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="font-display text-2xl">Tracking-Schritte</h1>
        <Link href={new_path} className="btn btn-primary btn-sm">
          + Neuer Schritt
        </Link>
      </div>

      <div className="panel mt-5">
        <div className="grid grid-cols-[60px_1fr_140px_120px] gap-3 panel-head eyebrow">
          <span>#</span>
          <span>Titel (DE)</span>
          <span>Visual</span>
          <span></span>
        </div>
        <div className="px-5">
          {steps.map((s) => (
            <div
              key={s.id}
              className="grid grid-cols-[60px_1fr_140px_120px] items-center gap-3 border-b border-divider py-3.5"
            >
              <span className="font-display font-semibold">{s.position}</span>
              <span className="font-display font-medium">{s.title}</span>
              <span className="text-sm text-muted">{s.visual}</span>
              <span className="text-right text-sm">
                <Link href={s.edit_path} className="font-semibold text-blue no-underline hover:underline">
                  Bearbeiten
                </Link>
                <button onClick={() => destroy(s.delete_path)} className="ml-3 cursor-pointer text-muted hover:text-ink">
                  Löschen
                </button>
              </span>
            </div>
          ))}
          {steps.length === 0 ? <div className="py-6 text-muted">Noch keine Schritte angelegt.</div> : null}
        </div>
      </div>
    </>
  );
}
