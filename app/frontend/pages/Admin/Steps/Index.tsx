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
      <div className="flex items-center justify-between">
        <h1 className="font-display text-xl">Tracking-Schritte</h1>
        <Link href={new_path} className="border-2 border-cream/40 bg-pistachio px-4 py-2 text-sm text-espresso">
          + Neuer Schritt
        </Link>
      </div>

      <table className="mt-4 w-full text-sm">
        <thead>
          <tr className="text-left text-cream/60">
            <th className="py-2">#</th>
            <th>Titel (DE)</th>
            <th>Visual</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
          {steps.map((s) => (
            <tr key={s.id} className="border-t border-cream/10">
              <td className="py-2">{s.position}</td>
              <td>{s.title}</td>
              <td className="text-cream/60">{s.visual}</td>
              <td className="text-right">
                <Link href={s.edit_path} className="mr-4 underline-offset-4 hover:underline">
                  Bearbeiten
                </Link>
                <button onClick={() => destroy(s.delete_path)} className="cursor-pointer text-cherry">
                  Löschen
                </button>
              </td>
            </tr>
          ))}
          {steps.length === 0 ? (
            <tr>
              <td colSpan={4} className="py-4 text-cream/50">
                Noch keine Schritte angelegt.
              </td>
            </tr>
          ) : null}
        </tbody>
      </table>
    </>
  );
}
