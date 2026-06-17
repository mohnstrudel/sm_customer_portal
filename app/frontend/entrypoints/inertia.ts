import { createInertiaApp } from "@inertiajs/react";
import AppLayout from "@/layouts/AppLayout";
import { resolvePage } from "@/utils/resolvePage";

const appElement = document.getElementById("app");
const initialPage = appElement?.dataset.page ? JSON.parse(appElement.dataset.page) : undefined;

void createInertiaApp({
  progress: { color: "#F2557D", showSpinner: false },
  layout: () => AppLayout,
  page: initialPage,
  resolve: resolvePage,
});
