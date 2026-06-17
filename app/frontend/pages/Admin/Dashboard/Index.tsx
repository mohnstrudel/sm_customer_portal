import { Head, Link } from "@inertiajs/react";
import TrackingJourney from "@/components/tracking/TrackingJourney";
import { visualColors } from "@/utils/stepVisual";
import type { OrderView } from "@/components/tracking/types";

const JOURNEY_LABELS = {
  route: "Lieferroute",
  eta: "Voraussichtlich",
  done: "Erledigt",
  updating: "Status wird aktualisiert",
};

export default function AdminDashboard({ orders }: { orders: OrderView[] }) {
  return (
    <>
      <Head title="Live-Vorschau" />

      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="font-display text-2xl">Live-Kundenvorschau</h1>
          <p className="mt-1 text-sm text-muted">
            Die letzten {orders.length} Bestellungen – genau so, wie der Kunde sie sieht.
          </p>
        </div>
        <Link href="/admin/warehouses" className="btn btn-ghost btn-sm">
          Mapping bearbeiten
        </Link>
      </div>

      <div className="mt-6 flex flex-col gap-7">
        {orders.map((order) => {
          const c = visualColors(order.status.visual);
          return (
            <div key={order.id}>
              <div className="mb-2 flex flex-wrap items-center gap-3">
                <span className="font-label font-bold">#{order.id}</span>
                <span className="text-sm text-muted">{order.title}</span>
                <span className="badge ml-auto" style={{ background: c.bg, color: c.ink }}>
                  ● {order.status.label}
                </span>
              </div>
              <TrackingJourney journey={order.journey} t={JOURNEY_LABELS} />
            </div>
          );
        })}
        {orders.length === 0 ? <p className="text-muted">Keine Bestellungen.</p> : null}
      </div>
    </>
  );
}
