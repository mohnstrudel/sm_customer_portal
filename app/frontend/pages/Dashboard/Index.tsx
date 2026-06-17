import { Head } from "@inertiajs/react";
import OrderCard from "@/components/tracking/OrderCard";
import FigureIcon from "@/components/FigureIcon";
import type { OrderView } from "@/components/tracking/types";

type Props = {
  orders: OrderView[];
  t: { title: string; subtitle: string; track: string; empty: string };
};

export default function DashboardIndex({ orders, t }: Props) {
  return (
    <>
      <Head title={t.title} />
      <h1 className="font-display text-3xl">{t.title}</h1>
      <p className="mt-1 text-muted">{t.subtitle}</p>

      {orders.length ? (
        <div className="mt-7 grid gap-5 [grid-template-columns:repeat(auto-fill,minmax(280px,1fr))]">
          {orders.map((order) => (
            <OrderCard key={order.id} order={order} trackLabel={t.track} />
          ))}
        </div>
      ) : (
        <div className="card mt-7 flex flex-col items-center gap-3 py-12 text-center">
          <FigureIcon className="h-[72px] w-[60px] [animation:bob_1.6s_ease-in-out_infinite]" />
          <p className="text-faint">{t.empty}</p>
        </div>
      )}
    </>
  );
}
