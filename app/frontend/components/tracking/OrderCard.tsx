import { Link } from "@inertiajs/react";
import { visualColors } from "@/utils/stepVisual";
import type { OrderView } from "./types";

export default function OrderCard({ order, trackLabel }: { order: OrderView; trackLabel: string }) {
  const c = visualColors(order.status.visual);

  return (
    <div className="card flex flex-col gap-4">
      <div className="flex items-center justify-between">
        <span className="font-label text-[14px] font-bold">#{order.id}</span>
        <span className="text-xs text-faint">{order.placed_at}</span>
      </div>

      <div className="font-display text-base font-medium leading-snug">{order.title}</div>

      <span className="badge w-fit" style={{ background: c.bg, color: c.ink }}>
        ● {order.status.label}
      </span>

      <Link href={`/orders/${order.id}`} prefetch className="btn btn-primary mt-auto">
        {trackLabel}
      </Link>
    </div>
  );
}
