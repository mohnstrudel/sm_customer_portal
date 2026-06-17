// Accent colours per tracking `visual`. One source of truth driving the
// per-step circle / icon / badge tints in the journey.
const STEP_VISUAL: Record<string, { color: string; bg: string; ink: string }> = {
  factory: { color: "#ffc107", bg: "#fff1cc", ink: "#b07a00" },
  warehouse: { color: "#9775fa", bg: "#eee6ff", ink: "#7a52e0" },
  transit: { color: "#4dabf7", bg: "#dcf0fe", ink: "#1c7fd6" },
  out_for_delivery: { color: "#4c6ef5", bg: "#e4e9ff", ink: "#3551d6" },
  delivered: { color: "#94d82d", bg: "#eaf7d4", ink: "#5c8a0e" },
  generic: { color: "#c9beb0", bg: "#f4eee4", ink: "#9a8f86" },
};

export function visualColors(visual: string) {
  return STEP_VISUAL[visual] ?? STEP_VISUAL.generic;
}
