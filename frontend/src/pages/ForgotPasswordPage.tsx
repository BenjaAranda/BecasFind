import { useState, type FormEvent } from 'react';
import { isAxiosError } from 'axios';
import { Mail, CheckCircle2 } from 'lucide-react';
import api from '../services/api';
import RecoveryLayout from '../components/common/RecoveryLayout';
import { authFormError } from '../utils/authFormError';
import { buttonLink, buttonPrimary, fieldInput, fieldLabel, noticeError } from '../components/ui/styles';

export default function ForgotPasswordPage() {
  const [email, setEmail] = useState('');
  const [sent, setSent] = useState(false);
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  async function handleSubmit(event: FormEvent) {
    event.preventDefault();
    if (loading) return;
    setError('');
    setLoading(true);
    try {
      await api.post('/auth/forgot-password', { email: email.trim() });
      setSent(true);
    } catch (err: unknown) {
      const status = isAxiosError(err) ? err.response?.status : undefined;
      setError(status === 429 ? 'Has realizado demasiados intentos. Espera unos minutos antes de volver a solicitar el enlace.'
        : status === 503 ? 'La recuperación por correo aún no está disponible. Inténtalo más tarde.'
        : authFormError(err, 'No pudimos procesar tu solicitud. Revisa tu conexión e inténtalo de nuevo.'));
    } finally {
      setLoading(false);
    }
  }

  return (
    <RecoveryLayout title="Recupera tu acceso" description="Escribe el correo que usaste al registrarte. Te enviaremos un enlace para elegir una nueva contraseña.">
      {sent ? (
        <div role="status" className="rounded-sm border-l-2 border-open bg-open-wash p-5 text-open">
          <CheckCircle2 className="mb-3" aria-hidden="true" />
          <p className="font-semibold mb-2">Revisa tu correo</p>
          <p className="text-sm leading-relaxed">Si el correo está registrado, recibirás un enlace que vence en 15 minutos. Revisa también la carpeta de spam.</p>
          <button type="button" onClick={() => setSent(false)} className={`${buttonLink} mt-2`}>Solicitar otro enlace</button>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="space-y-5" aria-busy={loading}>
          {error && <p role="alert" className={noticeError}>{error}</p>}
          <div>
            <label htmlFor="recovery-email" className={fieldLabel}>Correo electrónico</label>
            <input id="recovery-email" type="email" autoComplete="email" maxLength={254} required value={email}
              onChange={event => setEmail(event.target.value)} disabled={loading}
              className={`${fieldInput} min-h-12`} placeholder="tu@correo.cl" />
          </div>
          <button type="submit" disabled={loading} className={`${buttonPrimary} min-h-12 w-full`}>
            <Mail size={18} aria-hidden="true" />{loading ? 'Enviando solicitud…' : 'Enviar enlace de recuperación'}
          </button>
        </form>
      )}
    </RecoveryLayout>
  );
}
