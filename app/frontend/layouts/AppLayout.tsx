import { Link, usePage } from "@inertiajs/react";
import type { ReactNode } from "react";

type SharedProps = {
  auth?: { customer: { email: string } | null };
  flash?: { notice: string | null; alert: string | null };
};

export default function AppLayout({ children }: { children: ReactNode }) {
  const { auth, flash } = usePage().props as SharedProps;
  const customer = auth?.customer;

  return (
    <div className="min-h-screen bg-cream text-espresso">
      <header className="border-b-4 border-espresso bg-vanilla">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-2 px-4 py-3">
          <Link href="/" className="flex items-center gap-2 no-underline">
            <span className="text-2xl" aria-hidden="true">
              🍫
            </span>
            <strong className="font-display tracking-wide text-espresso">HANDSOME CAKE</strong>
          </Link>

          {customer ? (
            <div className="flex items-center gap-3 text-sm">
              <span className="hidden text-espresso/70 sm:inline">{customer.email}</span>
              <Link
                href="/logout"
                method="delete"
                as="button"
                className="cursor-pointer border-2 border-espresso bg-latte px-3 py-1 font-pixel text-xs shadow-[3px_3px_0_0] shadow-espresso active:translate-x-[2px] active:translate-y-[2px] active:shadow-none"
              >
                Logout
              </Link>
            </div>
          ) : null}
        </div>
      </header>

      <main className="mx-auto max-w-5xl px-4 py-8">
        {flash?.alert ? (
          <div className="mb-6 border-2 border-espresso bg-cherry px-4 py-2 font-pixel text-sm text-vanilla">
            {flash.alert}
          </div>
        ) : null}
        {flash?.notice ? (
          <div className="mb-6 border-2 border-espresso bg-pistachio px-4 py-2 font-pixel text-sm text-espresso">
            {flash.notice}
          </div>
        ) : null}

        {children}
      </main>
    </div>
  );
}
