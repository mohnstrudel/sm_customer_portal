import { Link, usePage } from "@inertiajs/react";
import type { ReactNode } from "react";
import FigureIcon from "@/components/FigureIcon";

type SharedProps = {
  auth?: { customer: { email: string } | null };
  flash?: { notice: string | null; alert: string | null };
};

export default function AppLayout({ children }: { children: ReactNode }) {
  const page = usePage();
  const { auth, flash } = page.props as SharedProps;
  const customer = auth?.customer;

  const ordersActive = page.url === "/" || page.url.startsWith("/orders");
  const chatActive = page.url.startsWith("/conversations");
  const emailActive = page.url.startsWith("/support_email");

  return (
    <div className="min-h-screen">
      <header className="app-header">
        <Link href="/" className="flex items-center gap-2.5 no-underline">
          <FigureIcon className="h-9 w-[30px]" />
          <span className="font-display text-2xl font-bold tracking-tight text-ink">Handsome Cake</span>
        </Link>

        {customer ? (
          <>
            <nav className="ml-2 flex gap-1">
              <Link href="/" className={ordersActive ? "nav-pill nav-pill-active" : "nav-pill"}>
                Bestellungen
              </Link>
              <Link href="/conversations" className={chatActive ? "nav-pill nav-pill-active" : "nav-pill"}>
                Support-Chat
              </Link>
              <Link href="/support_email/new" className={emailActive ? "nav-pill nav-pill-active" : "nav-pill"}>
                E-Mail
              </Link>
            </nav>
            <div className="ml-auto flex items-center gap-3">
              <span className="hidden text-sm text-muted sm:inline">{customer.email}</span>
              <Link href="/logout" method="delete" as="button" className="btn btn-ghost btn-sm">
                Abmelden
              </Link>
            </div>
          </>
        ) : null}
      </header>

      <main className="mx-auto max-w-5xl px-6 py-9">
        {flash?.alert ? <div className="flash flash-alert">{flash.alert}</div> : null}
        {flash?.notice ? <div className="flash flash-notice">{flash.notice}</div> : null}
        {children}
      </main>
    </div>
  );
}
