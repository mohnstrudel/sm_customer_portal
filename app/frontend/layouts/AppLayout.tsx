import { Link, usePage } from "@inertiajs/react";
import type { ReactNode } from "react";
import FigureIcon from "@/components/FigureIcon";

type SharedProps = {
  auth?: { customer: { email: string } | null };
  flash?: { notice: string | null; alert: string | null };
  locale?: string;
  nav?: { orders: string; chat: string; email: string; logout: string };
  set_locale_paths?: { de: string; en: string };
};

function LocaleSwitcher({ locale, paths }: { locale?: string; paths?: { de: string; en: string } }) {
  if (!paths) return null;
  return (
    <div className="locale-toggle">
      <Link href={paths.de} preserveScroll className={locale === "de" ? "locale-pill locale-pill-active" : "locale-pill"}>
        DE
      </Link>
      <Link href={paths.en} preserveScroll className={locale === "en" ? "locale-pill locale-pill-active" : "locale-pill"}>
        EN
      </Link>
    </div>
  );
}

export default function AppLayout({ children }: { children: ReactNode }) {
  const page = usePage();
  const { auth, flash, locale, nav, set_locale_paths } = page.props as SharedProps;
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
          <nav className="ml-2 flex gap-1">
            <Link href="/" className={ordersActive ? "nav-pill nav-pill-active" : "nav-pill"}>
              {nav?.orders}
            </Link>
            <Link href="/conversations" className={chatActive ? "nav-pill nav-pill-active" : "nav-pill"}>
              {nav?.chat}
            </Link>
            <Link href="/support_email/new" className={emailActive ? "nav-pill nav-pill-active" : "nav-pill"}>
              {nav?.email}
            </Link>
          </nav>
        ) : null}

        <div className="ml-auto flex items-center gap-3">
          <LocaleSwitcher locale={locale} paths={set_locale_paths} />
          {customer ? (
            <>
              <span className="hidden text-sm text-muted sm:inline">{customer.email}</span>
              <Link href="/logout" method="delete" as="button" className="btn btn-ghost btn-sm">
                {nav?.logout}
              </Link>
            </>
          ) : null}
        </div>
      </header>

      <main className="mx-auto max-w-5xl px-6 py-9">
        {flash?.alert ? <div className="flash flash-alert">{flash.alert}</div> : null}
        {flash?.notice ? <div className="flash flash-notice">{flash.notice}</div> : null}
        {children}
      </main>
    </div>
  );
}
