import { Link, usePage } from "@inertiajs/react";
import type { ReactNode } from "react";
import FigureIcon from "@/components/FigureIcon";

type SharedProps = {
  admin?: { email: string } | null;
  flash?: { notice: string | null; alert: string | null };
};

export default function AdminLayout({ children }: { children: ReactNode }) {
  const page = usePage();
  const { admin, flash } = page.props as SharedProps;
  const navClass = (prefix: string, exact = false) =>
    (exact ? page.url === prefix : page.url.startsWith(prefix))
      ? "nav-pill nav-pill-active"
      : "nav-pill";

  return (
    <div className="min-h-screen">
      <header className="app-header">
        <div className="flex items-center gap-2.5">
          <FigureIcon className="h-8 w-7" />
          <span className="font-display text-lg font-bold">Handsome Cake</span>
          <span className="badge badge-violet">Admin</span>
        </div>

        {admin ? (
          <>
            <nav className="ml-2 flex gap-1">
              <Link href="/admin" className={navClass("/admin", true)}>
                Dashboard
              </Link>
              <Link href="/admin/warehouses" className={navClass("/admin/warehouses")}>
                Warehouses
              </Link>
              <Link href="/admin/steps" className={navClass("/admin/steps")}>
                Schritte
              </Link>
            </nav>
            <Link href="/admin/logout" method="delete" as="button" className="btn btn-ghost btn-sm ml-auto">
              Logout
            </Link>
          </>
        ) : null}
      </header>

      <main className="mx-auto max-w-6xl px-6 py-9">
        {flash?.alert ? <div className="flash flash-alert">{flash.alert}</div> : null}
        {flash?.notice ? <div className="flash flash-notice">{flash.notice}</div> : null}
        {children}
      </main>
    </div>
  );
}
