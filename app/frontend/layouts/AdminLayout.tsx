import { Link, usePage } from "@inertiajs/react";
import type { ReactNode } from "react";

type SharedProps = {
  admin?: { email: string } | null;
  flash?: { notice: string | null; alert: string | null };
};

export default function AdminLayout({ children }: { children: ReactNode }) {
  const { admin, flash } = usePage().props as SharedProps;

  return (
    <div className="min-h-screen bg-cocoa text-cream">
      <header className="border-b-4 border-espresso bg-espresso">
        <div className="mx-auto flex max-w-6xl items-center justify-between px-4 py-3">
          <div className="flex items-center gap-5">
            <span className="font-display text-sm">🍫 Handsome Cake · Admin</span>
            {admin ? (
              <nav className="flex gap-4 text-sm">
                <Link href="/admin/warehouses" className="underline-offset-4 hover:underline">
                  Warehouses
                </Link>
                <Link href="/admin/steps" className="underline-offset-4 hover:underline">
                  Schritte
                </Link>
              </nav>
            ) : null}
          </div>
          {admin ? (
            <Link
              href="/admin/logout"
              method="delete"
              as="button"
              className="cursor-pointer border-2 border-cream/40 px-3 py-1 text-xs hover:bg-cream/10"
            >
              Logout
            </Link>
          ) : null}
        </div>
      </header>

      <main className="mx-auto max-w-6xl px-4 py-8">
        {flash?.alert ? (
          <div className="mb-4 border-2 border-cherry bg-cherry/20 px-4 py-2 text-sm">{flash.alert}</div>
        ) : null}
        {flash?.notice ? (
          <div className="mb-4 border-2 border-pistachio bg-pistachio/20 px-4 py-2 text-sm">{flash.notice}</div>
        ) : null}
        {children}
      </main>
    </div>
  );
}
