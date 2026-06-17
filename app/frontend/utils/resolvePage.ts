import type { ComponentType } from "react";

type PageModule = { default: ComponentType };

const pages = import.meta.glob<PageModule>("../pages/**/*.tsx");

export async function resolvePage(name: string): Promise<ComponentType> {
  const importer = pages[`../pages/${name}.tsx`];
  if (!importer) {
    throw new Error(
      `Inertia page not found: "${name}". Known pages: ${Object.keys(pages).join(", ")}`,
    );
  }
  const module = await importer();
  return module.default;
}
