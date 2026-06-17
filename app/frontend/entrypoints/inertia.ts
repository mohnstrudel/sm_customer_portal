import { createInertiaApp } from "@inertiajs/react";
import { createElement, type ComponentType, type ReactNode } from "react";
import { createRoot } from "react-dom/client";
import AppLayout from "@/layouts/AppLayout";
import { resolvePage } from "@/utils/resolvePage";

type PageWithLayout = ComponentType & { layout?: (page: ReactNode) => ReactNode };

void createInertiaApp({
  progress: { color: "#F2557D", showSpinner: false },
  resolve: async (name) => {
    const page = (await resolvePage(name)) as PageWithLayout;
    page.layout ??= (content) => createElement(AppLayout, null, content);
    return page;
  },
  setup({ el, App, props }) {
    createRoot(el).render(createElement(App, props));
  },
});
