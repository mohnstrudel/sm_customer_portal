import { Head } from "@inertiajs/react";
import OrderCard from "@/components/tracking/OrderCard";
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
        <p className="mt-7 text-faint">{t.empty}</p>
      )}
    </>
  );
}
