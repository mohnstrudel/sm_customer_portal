import { useForm } from "@inertiajs/react";
import type { FormEvent } from "react";

export type StepData = {
  title_de: string | null;
  title_en: string | null;
  description_de: string | null;
  description_en: string | null;
  eta_text_de: string | null;
  eta_text_en: string | null;
  position: number;
  visual: string;
};

type Props = {
  step: StepData;
  visuals: string[];
  action: string;
  method: "post" | "patch";
};

export default function StepForm({ step, visuals, action, method }: Props) {
  const form = useForm({
    title_de: step.title_de ?? "",
    title_en: step.title_en ?? "",
    description_de: step.description_de ?? "",
    description_en: step.description_en ?? "",
    eta_text_de: step.eta_text_de ?? "",
    eta_text_en: step.eta_text_en ?? "",
    position: step.position ?? 0,
    visual: step.visual ?? "generic",
  });

  function submit(event: FormEvent) {
    event.preventDefault();
    if (method === "patch") form.patch(action);
    else form.post(action);
  }

  const field = "w-full border-2 border-cream/30 bg-cocoa px-3 py-2 outline-none focus:border-strawberry";

  return (
    <form onSubmit={submit} className="mt-4 flex max-w-2xl flex-col gap-4">
      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
        <label className="text-sm">
          Titel (DE)
          <input className={field} value={form.data.title_de} onChange={(e) => form.setData("title_de", e.target.value)} />
        </label>
        <label className="text-sm">
          Titel (EN)
          <input className={field} value={form.data.title_en} onChange={(e) => form.setData("title_en", e.target.value)} />
        </label>
        <label className="text-sm">
          Beschreibung (DE)
          <textarea className={field} value={form.data.description_de} onChange={(e) => form.setData("description_de", e.target.value)} />
        </label>
        <label className="text-sm">
          Beschreibung (EN)
          <textarea className={field} value={form.data.description_en} onChange={(e) => form.setData("description_en", e.target.value)} />
        </label>
        <label className="text-sm">
          ETA-Text (DE)
          <input className={field} placeholder="~5–7 Tage" value={form.data.eta_text_de} onChange={(e) => form.setData("eta_text_de", e.target.value)} />
        </label>
        <label className="text-sm">
          ETA-Text (EN)
          <input className={field} placeholder="~5–7 days" value={form.data.eta_text_en} onChange={(e) => form.setData("eta_text_en", e.target.value)} />
        </label>
        <label className="text-sm">
          Position
          <input type="number" className={field} value={form.data.position} onChange={(e) => form.setData("position", Number(e.target.value))} />
        </label>
        <label className="text-sm">
          Visual
          <select className={field} value={form.data.visual} onChange={(e) => form.setData("visual", e.target.value)}>
            {visuals.map((v) => (
              <option key={v} value={v}>
                {v}
              </option>
            ))}
          </select>
        </label>
      </div>

      <button
        type="submit"
        disabled={form.processing}
        className="w-fit cursor-pointer border-2 border-cream/40 bg-strawberry px-4 py-2 text-cream disabled:opacity-60"
      >
        Speichern
      </button>
    </form>
  );
}
