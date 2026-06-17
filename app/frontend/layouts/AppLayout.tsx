import type { ReactNode } from "react";

export default function AppLayout({ children }: { children: ReactNode }) {
  return (
    <div className="min-h-screen bg-cream text-espresso">
      <header className="border-b-4 border-espresso bg-vanilla">
        <div className="mx-auto flex max-w-5xl items-center gap-2 px-4 py-3">
          <span className="text-2xl" aria-hidden="true">
            🍫
          </span>
          <strong className="font-display tracking-wide">HANDSOME CAKE</strong>
        </div>
      </header>

      <main className="mx-auto max-w-5xl px-4 py-8">{children}</main>
    </div>
  );
}
