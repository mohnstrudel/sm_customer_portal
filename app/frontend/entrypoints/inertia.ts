import { createInertiaApp } from "@inertiajs/react";
import { createElement, type ComponentType, type ReactNode } from "react";
import AppLayout from "@/layouts/AppLayout";
import AdminLayout from "@/layouts/AdminLayout";
import { resolvePage } from "@/utils/resolvePage";

type PageWithLayout = ComponentType & { layout?: (page: ReactNode) => ReactNode };

const appElement = document.getElementById("app");
const initialPage = appElement?.dataset.page ? JSON.parse(appElement.dataset.page) : undefined;

void createInertiaApp({
  progress: { color: "#F2557D", showSpinner: false },
  page: initialPage,
  resolve: async (name) => {
    const page = (await resolvePage(name)) as PageWithLayout;
    if (page.layout === undefined) {
      const Layout = name.startsWith("Admin/") ? AdminLayout : AppLayout;
      page.layout = (content) => createElement(Layout, null, content);
    }
    return page;
  },
});
