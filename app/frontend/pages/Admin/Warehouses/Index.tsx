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
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl">Warehouse-Mapping</h1>
          {unmapped_count > 0 ? (
            <p className="mt-1 text-sm font-semibold text-amber-ink">
              {unmapped_count} Warehouse(s) noch nicht gemappt.
            </p>
          ) : null}
        </div>
        <button onClick={() => router.post(sync_path)} className="btn btn-primary btn-sm">
          Aus StoreMate synchronisieren
        </button>
      </div>

      <div className="panel mt-5">
        <div className="grid grid-cols-[1fr_240px_160px] gap-3 panel-head eyebrow">
          <span>Warehouse (StoreMate)</span>
          <span>Kundenschritt</span>
          <span>Zuletzt synchronisiert</span>
        </div>
        <div className="px-5">
          {warehouses.map((w) => (
            <div
              key={w.id}
              className={`grid grid-cols-[1fr_240px_160px] items-center gap-3 border-b border-divider py-3 ${
                w.step_id ? "" : "bg-amber-bg/50"
              }`}
            >
              <span className="font-display font-medium">
                {w.name} <span className="text-faint">({w.warehouse_id})</span>
              </span>
              <select
                defaultValue={w.step_id ?? ""}
                onChange={(e) => router.patch(w.update_path, { warehouse_step_id: e.target.value })}
                className="input py-2"
              >
                <option value="">— nicht gemappt —</option>
                {steps.map((s) => (
                  <option key={s.id} value={s.id}>
                    {s.title}
                  </option>
                ))}
              </select>
              <span className="text-sm text-faint">
                {w.synced_at ? new Date(w.synced_at).toLocaleString() : "—"}
              </span>
            </div>
          ))}
          {warehouses.length === 0 ? (
            <div className="py-6 text-muted">Noch keine Warehouses. Klick auf „Aus StoreMate synchronisieren".</div>
          ) : null}
        </div>
      </div>
    </>
  );
}
