export type Step = {
  title: string;
  description: string;
  eta: string | null;
  visual: string;
  state: string;
};

export type Journey = { unmapped: boolean; steps: Step[] };

export type OrderItem = {
  product_id: string;
  name: string;
  variant: string | null;
  quantity: number;
};

export type OrderView = {
  id: string;
  number: string;
  placed_at: string | null;
  total: string | null;
  title: string | null;
  items: OrderItem[];
  status: { label: string | null; visual: string; unmapped: boolean };
  journey: Journey;
};

export type JourneyLabels = {
  route: string;
  eta: string;
  done: string;
  updating: string;
};
