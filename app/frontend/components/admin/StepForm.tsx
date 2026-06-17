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

  return (
    <form onSubmit={submit} className="card mt-5 max-w-2xl rounded-3xl">
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
        <div>
          <label className="label-eyebrow">Titel (DE)</label>
          <input className="input" value={form.data.title_de} onChange={(e) => form.setData("title_de", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">Titel (EN)</label>
          <input className="input" value={form.data.title_en} onChange={(e) => form.setData("title_en", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">Beschreibung (DE)</label>
          <textarea className="input" rows={3} value={form.data.description_de} onChange={(e) => form.setData("description_de", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">Beschreibung (EN)</label>
          <textarea className="input" rows={3} value={form.data.description_en} onChange={(e) => form.setData("description_en", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">ETA-Text (DE)</label>
          <input className="input" placeholder="~5–7 Tage" value={form.data.eta_text_de} onChange={(e) => form.setData("eta_text_de", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">ETA-Text (EN)</label>
          <input className="input" placeholder="~5–7 days" value={form.data.eta_text_en} onChange={(e) => form.setData("eta_text_en", e.target.value)} />
        </div>
        <div>
          <label className="label-eyebrow">Position</label>
          <input type="number" className="input" value={form.data.position} onChange={(e) => form.setData("position", Number(e.target.value))} />
        </div>
        <div>
          <label className="label-eyebrow">Visual</label>
          <select className="input" value={form.data.visual} onChange={(e) => form.setData("visual", e.target.value)}>
            {visuals.map((v) => (
              <option key={v} value={v}>
                {v}
              </option>
            ))}
          </select>
        </div>
      </div>

      <button type="submit" disabled={form.processing} className="btn btn-primary mt-5">
        Speichern
      </button>
    </form>
  );
}
