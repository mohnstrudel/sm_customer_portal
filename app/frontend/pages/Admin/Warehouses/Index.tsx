import { Head, router } from "@inertiajs/react";

type Warehouse = {
  id: number;
  warehouse_id: string;
  name: string;
  step_id: number | null;
  synced_at: string | null;
  update_path: string;
};
type Step = { id: number; title: string };

type Props = {
  warehouses: Warehouse[];
  steps: Step[];
  sync_path: string;
  unmapped_count: number;
};

export default function AdminWarehouses({ warehouses, steps, sync_path, unmapped_count }: Props) {
  return (
    <>
      <Head title="Warehouse-Mapping" />
      <div className="flex items-center justify-between">
        <h1 className="font-display text-xl">Warehouse-Mapping</h1>
        <button
          onClick={() => router.post(sync_path)}
          className="cursor-pointer border-2 border-cream/40 bg-blueberry px-4 py-2 text-sm text-cream"
        >
          Aus StoreMate synchronisieren
        </button>
      </div>

      {unmapped_count > 0 ? (
        <p className="mt-2 text-sm text-honey">{unmapped_count} Warehouse(s) noch nicht gemappt.</p>
      ) : null}

      <table className="mt-4 w-full text-sm">
        <thead>
          <tr className="text-left text-cream/60">
            <th className="py-2">Warehouse (StoreMate)</th>
            <th>Kundenschritt</th>
            <th>Zuletzt synchronisiert</th>
          </tr>
        </thead>
        <tbody>
          {warehouses.map((w) => (
            <tr
              key={w.id}
              className={w.step_id ? "border-t border-cream/10" : "border-t border-cream/10 bg-honey/10"}
            >
              <td className="py-2">
                {w.name} <span className="text-cream/40">({w.warehouse_id})</span>
              </td>
              <td>
                <select
                  defaultValue={w.step_id ?? ""}
                  onChange={(e) => router.patch(w.update_path, { warehouse_step_id: e.target.value })}
                  className="border-2 border-cream/30 bg-cocoa px-2 py-1"
                >
                  <option value="">— nicht gemappt —</option>
                  {steps.map((s) => (
                    <option key={s.id} value={s.id}>
                      {s.title}
                    </option>
                  ))}
                </select>
              </td>
              <td className="text-cream/40">
                {w.synced_at ? new Date(w.synced_at).toLocaleString() : "—"}
              </td>
            </tr>
          ))}
          {warehouses.length === 0 ? (
            <tr>
              <td colSpan={3} className="py-4 text-cream/50">
                Noch keine Warehouses. Klick auf „Aus StoreMate synchronisieren".
              </td>
            </tr>
          ) : null}
        </tbody>
      </table>
    </>
  );
}
