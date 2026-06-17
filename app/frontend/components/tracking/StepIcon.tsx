type Props = { visual: string; stroke: string; size?: number };

export default function StepIcon({ visual, stroke, size = 30 }: Props) {
  const common = {
    viewBox: "0 0 32 32",
    width: size,
    height: size,
    fill: "none",
    stroke,
    strokeWidth: 2.4,
    strokeLinejoin: "round" as const,
    strokeLinecap: "round" as const,
  };

  switch (visual) {
    case "factory":
      return (
        <svg {...common}>
          <path d="M4 27V15l6 3.8V15l6 3.8V11h8v16" />
          <path d="M3 27h26" />
          <path d="M22 11V7h3v4" />
        </svg>
      );
    case "warehouse":
      return (
        <svg {...common}>
          <path d="M16 4 27 9.5v13L16 28 5 22.5v-13z" />
          <path d="M5 9.5 16 15l11-5.5" />
          <path d="M16 15v13" />
        </svg>
      );
    case "transit":
      return (
        <svg {...common}>
          <path d="M3 9h13v12H3z" />
          <path d="M16 13h5l4 4v4h-9z" />
          <circle cx="9" cy="24" r="2.3" />
          <circle cx="22" cy="24" r="2.3" />
        </svg>
      );
    case "out_for_delivery":
      return (
        <svg {...common}>
          <path d="M16 4c-4.6 0-8 3.5-8 8 0 5.6 8 14 8 14s8-8.4 8-14c0-4.5-3.4-8-8-8z" />
          <circle cx="16" cy="12" r="3" />
        </svg>
      );
    case "delivered":
      return (
        <svg {...common}>
          <path d="M5 15 16 6l11 9" />
          <path d="M8 13.5V27h16V13.5" />
          <path d="M13 27v-6h6v6" />
        </svg>
      );
    default:
      return (
        <svg {...common}>
          <circle cx="16" cy="16" r="9" />
        </svg>
      );
  }
}
