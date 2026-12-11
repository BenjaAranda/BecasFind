import { useState, type FormEvent } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/useAuth';
import { ArrowRight, LoaderCircle } from 'lucide-react';
import AuthLayout from '../components/layout/AuthLayout';
import PasswordField from '../components/common/PasswordField';
import { authFormError } from '../utils/authFormError';
import { buttonPrimary, fieldInput, fieldLabel, focusRing, noticeError } from '../components/ui/styles';

export default function RegisterPage() {
  const { register } = useAuth();
  const navigate = useNavigate();

  const [nombreCompleto, setNombreCompleto] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    if (loading) return;
    setError('');

    if (password !== confirmPassword) {
      setError('Las contraseñas no coinciden');
      return;
    }

    if (password.length < 8) {
      setError('La contraseña debe tener al menos 8 caracteres');
      return;
    }

    if (!nombreCompleto.trim()) {
      setError('Escribe tu nombre completo.');
      return;
    }
    if (nombreCompleto.trim().length > 255) {
      setError('El nombre completo no puede superar 255 caracteres.');
      return;
    }
    if (new TextEncoder().encode(password).length > 72) {
      setError('La contraseña supera la longitud permitida. Usa menos caracteres.');
      return;
    }
    setLoading(true);
    try {
      await register(nombreCompleto.trim(), email.trim(), password);
      navigate('/explorar');
    } catch (err: unknown) {
      setError(authFormError(err, 'No pudimos registrar tu cuenta. Revisa tu conexión e intenta nuevamente.'));
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthLayout title="Crear cuenta" description="Organiza tus becas favoritas y encuentra opciones según tu perfil."
      footer={<p>¿Ya tienes cuenta? <Link to="/login" className={`font-semibold text-primary underline underline-offset-4 rounded-sm ${focusRing}`}>Ingresa aquí</Link></p>}>
      {error && <p role="alert" className={`${noticeError} mb-5`}>{error}</p>}
      <form onSubmit={handleSubmit} aria-busy={loading} className="space-y-5">
        <div>
          <label htmlFor="nombre" className={fieldLabel}>Nombre completo</label>
          <input id="nombre" type="text" required maxLength={255} autoComplete="name" disabled={loading} value={nombreCompleto}
            onChange={event => setNombreCompleto(event.target.value)} placeholder="María González"
            className={`${fieldInput} min-h-12`} />
        </div>
        <div>
          <label htmlFor="email" className={fieldLabel}>Correo electrónico</label>
          <input id="email" type="email" required maxLength={254} autoComplete="email" disabled={loading} value={email}
            onChange={event => setEmail(event.target.value)} placeholder="maria@email.com"
            className={`${fieldInput} min-h-12`} />
        </div>
        <PasswordField id="password" label="Contraseña" value={password} onChange={setPassword} disabled={loading} newPassword
          placeholder="Mínimo 8 caracteres" help="Usa entre 8 y 72 caracteres. Con tildes o símbolos, el máximo puede ser menor." />
        <PasswordField id="confirmPassword" label="Confirmar contraseña" value={confirmPassword} onChange={setConfirmPassword}
          disabled={loading} newPassword placeholder="Repite la contraseña" visibilityLabel="confirmación de contraseña" />
        <button type="submit" disabled={loading} className={`${buttonPrimary} min-h-12 w-full justify-between`}>
          {loading ? 'Creando cuenta…' : 'Crear cuenta'}
          {loading ? <LoaderCircle size={18} className="animate-spin motion-reduce:animate-none" aria-hidden="true" /> : <ArrowRight size={18} aria-hidden="true" />}
        </button>
        {loading && <p role="status" className="text-xs text-body">Creando tu cuenta…</p>}
      </form>
    </AuthLayout>
  );
}
