import FigureIcon from "@/components/FigureIcon";
import StepIcon from "./StepIcon";
import { visualColors } from "@/utils/stepVisual";
import type { Journey, JourneyLabels } from "./types";

export default function TrackingJourney({ journey, t }: { journey: Journey; t: JourneyLabels }) {
  const steps = journey.steps;
  const activeIndex = steps.findIndex((s) => s.state === "active");
  const pct = activeIndex >= 0 ? Math.round(((activeIndex + 0.5) / steps.length) * 100) : journey.unmapped ? 4 : 0;

  return (
    <section className="panel p-7">
      <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
        <span className="eyebrow">{t.route}</span>
        {journey.unmapped ? (
          <span className="badge badge-amber">{t.updating}</span>
        ) : (
          <span className="badge badge-lime">
            {activeIndex + 1} / {steps.length}
          </span>
        )}
      </div>

      <div className="mb-9 h-3 overflow-hidden rounded-full" style={{ background: "#f0e9dd" }}>
        <div
          className="h-full rounded-full"
          style={{
            width: `${pct}%`,
            background: "linear-gradient(90deg,#ffc107,#94d82d)",
            transition: "width .9s cubic-bezier(.34,1.56,.64,1)",
          }}
        />
      </div>

      <div className="overflow-x-auto pt-11">
        <div className="flex min-w-[720px] items-start">
          {steps.map((s, i) => {
            const c = visualColors(s.visual);
            const done = s.state === "done";
            const active = s.state === "active";
            const reached = done || active;
            const connectorReached = activeIndex >= 0 && i <= activeIndex;

            return (
              <div key={i} className="flex flex-1 items-start">
                {i > 0 ? (
                  <div
                    className="mt-[30px] h-[5px] flex-1 rounded-full"
                    style={
                      connectorReached
                        ? { background: "#94d82d" }
                        : {
                            background: "repeating-linear-gradient(90deg,#e2d8c8 0 7px,transparent 7px 13px)",
                            backgroundSize: "26px 5px",
                            animation: "dash 1.1s linear infinite",
                          }
                    }
                  />
                ) : null}

                <div className="relative flex w-32 flex-none flex-col items-center">
                  {active ? (
                    <FigureIcon className="absolute -top-[52px] h-[42px] w-9 [animation:bob_1.4s_ease-in-out_infinite]" />
                  ) : null}

                  <div
                    className="relative flex h-16 w-16 items-center justify-center rounded-[20px]"
                    style={{
                      background: reached ? c.bg : "#f4eee4",
                      border: active ? `3px solid ${c.color}` : reached ? `2px solid ${c.color}` : "2px solid #ece3d6",
                      boxShadow: active ? `0 0 0 5px ${c.color}2e, 0 10px 22px -8px rgba(43,36,64,.25)` : "none",
                    }}
                  >
                    <StepIcon visual={s.visual} stroke={reached ? c.ink : "#c9beb0"} />
                    {done ? (
                      <span
                        className="absolute -bottom-1.5 -right-1.5 flex h-6 w-6 items-center justify-center rounded-full border-2 border-white text-[13px] font-bold text-white [animation:pop_.3s_cubic-bezier(.34,1.56,.64,1)]"
                        style={{ background: "#94d82d" }}
                      >
                        ✓
                      </span>
                    ) : null}
                  </div>

                  <div
                    className="mt-3.5 text-center font-display text-[15px] font-medium leading-tight"
                    style={{ color: reached ? "#2b2440" : "#9a8f86" }}
                  >
                    {s.title}
                  </div>

                  {active && s.eta ? (
                    <div
                      className="mt-3 rounded-2xl border px-3 py-2 text-center"
                      style={{ background: "#fff1cc", borderColor: "#ffe08a", boxShadow: "0 6px 16px -8px rgba(176,122,0,.5)" }}
                    >
                      <div className="eyebrow" style={{ color: "#b07a00" }}>
                        {t.eta}
                      </div>
                      <div className="font-display text-[15px] font-medium" style={{ color: "#7a5400" }}>
                        {s.eta}
                      </div>
                    </div>
                  ) : null}

                  {done ? <span className="badge badge-lime mt-3 text-xs">{t.done}</span> : null}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
}
