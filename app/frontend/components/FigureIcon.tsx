// Brand mascot — a collectible-figure silhouette with four tintable parts.
// Placeholder stand-in for the Claude Design "FigureIcon" art; swap freely.
type Props = {
  hair?: string;
  dress?: string;
  skin?: string;
  base?: string;
  className?: string;
};

export default function FigureIcon({
  hair = "#9775fa",
  dress = "#ff8fab",
  skin = "#ffe0c4",
  base = "#4c6ef5",
  className = "",
}: Props) {
  return (
    <svg viewBox="0 0 30 36" fill="none" className={className} aria-hidden="true">
      <ellipse cx="15" cy="33.5" rx="9" ry="2.4" fill={base} />
      <path d="M15 15.5c-3.4 0-5.6 4-7.2 15.5h14.4C20.6 19.5 18.4 15.5 15 15.5z" fill={dress} />
      <rect x="13.4" y="12.6" width="3.2" height="4.4" rx="1.4" fill={skin} />
      <circle cx="15" cy="9.2" r="5.6" fill={skin} />
      <path
        d="M9.4 10.4C8.5 4.6 21.5 4.6 20.6 10.4c.9-1.3.9-3.6-.4-5.2C18.9 2.8 16.9 2 15 2s-3.9.8-5.2 3.2c-1.3 1.6-1.3 3.9-.4 5.2z"
        fill={hair}
      />
      <path d="M9.7 9.8c-1 2.2-1.1 4.8-.7 7l2.1-1c-.6-2-.9-4-.5-6.1z" fill={hair} />
      <path d="M20.3 9.8c1 2.2 1.1 4.8.7 7l-2.1-1c.6-2 .9-4 .5-6.1z" fill={hair} />
    </svg>
  );
}
