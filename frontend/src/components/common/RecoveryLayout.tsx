import { ArrowLeft } from 'lucide-react';
import { Link } from 'react-router-dom';
import type { ReactNode } from 'react';
import AuthLayout from '../layout/AuthLayout';
import { focusRing } from '../ui/styles';

/** Recuperación de contraseña: mismo marco que el acceso. */
export default function RecoveryLayout({ title, description, children }: {
  title: string; description: string; children: ReactNode;
}) {
  return (
    <AuthLayout title={title} description={description}
      footer={<Link to="/login" className={`inline-flex items-center gap-2 rounded-sm font-medium text-primary underline underline-offset-4 ${focusRing}`}>
        <ArrowLeft size={16} aria-hidden="true" /> Volver al inicio de sesión
      </Link>}>
      {children}
    </AuthLayout>
  );
}
