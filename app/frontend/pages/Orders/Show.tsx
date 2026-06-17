import { Head, Link } from "@inertiajs/react";
import TrackingJourney from "@/components/tracking/TrackingJourney";
import FigureIcon from "@/components/FigureIcon";
import { visualColors } from "@/utils/stepVisual";
import type { OrderView } from "@/components/tracking/types";

type Props = {
  order: OrderView;
  back_path: string;
  t: {
    back: string;
    title: string;
    order_label: string;
    route: string;
    eta: string;
    done: string;
    updating: string;
    items: string;
    qty: string;
    total: string;
    mascot_note: string;
  };
};

export default function OrderShow({ order, back_path, t }: Props) {
  const c = visualColors(order.status.visual);

  return (
    <>
      <Head title={`${t.order_label} #${order.id}`} />

      <Link href={back_path} className="btn btn-ghost btn-sm">
        {t.back}
      </Link>

      <div className="mb-6 mt-5 flex flex-wrap items-start justify-between gap-4">
        <div>
          <h1 className="font-display text-3xl leading-tight">{t.title}</h1>
          <p className="mt-1 text-muted">
            {t.order_label} <strong className="text-ink">#{order.id}</strong>
            {order.title ? ` · ${order.title}` : ""}
          </p>
        </div>
        <span className="badge" style={{ background: c.bg, color: c.ink }}>
          ● {order.status.label}
        </span>
      </div>

      <TrackingJourney
        journey={order.journey}
        t={{ route: t.route, eta: t.eta, done: t.done, updating: t.updating }}
      />

      <div
        className="mt-6 flex items-center gap-4 rounded-3xl border px-5 py-4"
        style={{ background: "linear-gradient(135deg,#eee6ff,#dcf0fe)", borderColor: "#e3daf5" }}
      >
        <FigureIcon className="h-[52px] w-11 flex-none [animation:bob_1.6s_ease-in-out_infinite]" />
        <div>
          <div className="font-display font-medium">Handsome Cake</div>
          <div className="text-sm" style={{ color: "#5b5276" }}>
            {t.mascot_note}
          </div>
        </div>
      </div>

      <div className="panel mt-6">
        <div className="panel-head eyebrow">{t.items}</div>
        <div className="px-5 pb-4">
          {order.items.map((item, i) => (
            <div key={i} className="flex items-center justify-between gap-4 border-b border-divider py-3.5">
              <div>
                <div className="font-display font-medium">{item.name}</div>
                <div className="text-sm text-muted">
                  {item.variant ? `${item.variant} · ` : ""}
                  {t.qty} {item.quantity}
                </div>
              </div>
            </div>
          ))}
          <div className="flex items-center justify-between py-4">
            <span className="font-display font-medium text-muted">{t.total}</span>
            <span className="font-label text-xl font-extrabold">{order.total}</span>
          </div>
        </div>
      </div>
    </>
  );
}
