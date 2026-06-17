import { Head } from "@inertiajs/react";
import StepForm, { type StepData } from "@/components/admin/StepForm";

type Props = { step: StepData; visuals: string[]; update_path: string };

export default function AdminStepEdit({ step, visuals, update_path }: Props) {
  return (
    <>
      <Head title="Schritt bearbeiten" />
      <h1 className="font-display text-xl">Schritt bearbeiten</h1>
      <StepForm step={step} visuals={visuals} action={update_path} method="patch" />
    </>
  );
}
