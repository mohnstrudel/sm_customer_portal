import { Head } from "@inertiajs/react";
import StepForm, { type StepData } from "@/components/admin/StepForm";

type Props = { step: StepData; visuals: string[]; create_path: string };

export default function AdminStepNew({ step, visuals, create_path }: Props) {
  return (
    <>
      <Head title="Neuer Schritt" />
      <h1 className="font-display text-xl">Neuer Schritt</h1>
      <StepForm step={step} visuals={visuals} action={create_path} method="post" />
    </>
  );
}
