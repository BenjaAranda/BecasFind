import { useState, type FormEvent } from 'react';
import { useNavigate, Link } from 'react-router-dom';
import { useAuth } from '../context/useAuth';
import { ArrowRight, LoaderCircle } from 'lucide-react';
import AuthLayout from '../components/layout/AuthLayout';
import PasswordField from '../components/common/PasswordField';
import { authFormError } from '../utils/authFormError';
import { buttonPrimary, fieldInput, fieldLabel, focusRing, noticeError } from '../components/ui/styles';

export default function LoginPage() {
  const { login } = useAuth();
  const navigate = useNavigate();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    if (loading) return;
    setError('');
    if (new TextEncoder().encode(password).length > 72) {
      setError('La contraseña supera la longitud permitida. Usa menos caracteres.');
      return;
    }
    setLoading(true);

    try {
      await login(email.trim(), password);
      navigate('/explorar');
    } catch (err: unknown) {
      setError(authFormError(err, 'Error de conexión. Intenta nuevamente.'));
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthLayout title="Iniciar sesión" description="Vuelve a tus favoritas y continúa buscando oportunidades para estudiar."
      footer={<p>¿Todavía no tienes cuenta? <Link to="/register" className={`font-semibold text-primary underline underline-offset-4 rounded-lg ${focusRing}`}>Regístrate</Link></p>}>
      {error && <p role="alert" className={`${noticeError} mb-5`}>{error}</p>}
      <form onSubmit={handleSubmit} aria-busy={loading} className="space-y-5">
        <div>
          <label htmlFor="email" className={fieldLabel}>Correo electrónico</label>
          <input id="email" type="email" required maxLength={254} autoComplete="email" disabled={loading}
            value={email} onChange={event => setEmail(event.target.value)} placeholder="maria@email.com"
            className={`${fieldInput} min-h-12`} />
        </div>
        <PasswordField id="password" label="Contraseña" value={password} onChange={setPassword} disabled={loading} placeholder="Tu contraseña" />
        <div className="text-right"><Link to="/forgot-password" className={`text-sm text-primary underline underline-offset-4 rounded-lg ${focusRing}`}>¿Olvidaste tu contraseña?</Link></div>
        <button type="submit" disabled={loading} className={`${buttonPrimary} min-h-12 w-full justify-between`}>
          {loading ? 'Ingresando…' : 'Ingresar'}
          {loading ? <LoaderCircle size={18} className="animate-spin motion-reduce:animate-none" aria-hidden="true" /> : <ArrowRight size={18} aria-hidden="true" />}
        </button>
        {loading && <p role="status" className="text-xs text-body">Comprobando tu acceso…</p>}
      </form>
    </AuthLayout>
  );
}
