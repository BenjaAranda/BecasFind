import AdminDialog from './AdminDialog';
import { buttonPrimary, buttonSecondary, fieldInput, fieldLabel, noticeError } from '../ui/styles';
import { useState } from 'react';
import { adminService } from '../../services/adminService';
import type { UsuarioDTO } from '../../types';

interface UsuarioFormProps {
  onClose: () => void;
  onSave: () => void;
  usuario?: UsuarioDTO | null;
}

export default function UsuarioForm({ onClose, onSave, usuario }: UsuarioFormProps) {
  const [email, setEmail] = useState(usuario?.email ?? '');
  const [password, setPassword] = useState('');
  const [nombreCompleto, setNombreCompleto] = useState(usuario?.nombreCompleto ?? '');
  const [idRol, setIdRol] = useState('2');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (loading) return;
    setError('');
    if (!nombreCompleto.trim()) {
      setError('Completa el nombre del usuario.');
      return;
    }
    if (!usuario && new TextEncoder().encode(password).length > 72) {
      setError('Usa una contraseña de hasta 72 bytes.');
      return;
    }
    setLoading(true);
    try {
      if (usuario) {
        await adminService.updateUsuario(usuario.idUsuario, { email: email.trim(), nombreCompleto: nombreCompleto.trim() });
      } else await adminService.createUsuario({
        email: email.trim(),
        password,
        nombreCompleto: nombreCompleto.trim(),
        idRol: Number(idRol),
      });
      onSave();
    } catch (err: unknown) {
      const axiosErr = err as { response?: { data?: { message?: string } } };
      setError(axiosErr.response?.data?.message || 'No se pudo guardar el usuario');
    } finally {
      setLoading(false);
    }
  };

  return (
    <AdminDialog title={usuario ? 'Editar usuario' : 'Nuevo usuario'} busy={loading} onClose={onClose}>
        {error && <div role="alert" className={`${noticeError} mb-4`}>{error}</div>}

        <form onSubmit={handleSubmit}>
          <fieldset disabled={loading} className="space-y-4 min-w-0">
          <div>
            <label htmlFor="beca-field-21" className={fieldLabel}>Nombre completo *</label>
            <input id="beca-field-21" autoComplete="name" maxLength={255} required value={nombreCompleto} onChange={e => setNombreCompleto(e.target.value)} className={fieldInput} />
          </div>
          <div>
            <label htmlFor="beca-field-22" className={fieldLabel}>Email *</label>
            <input id="beca-field-22" type="email" autoComplete="email" maxLength={254} required value={email} onChange={e => setEmail(e.target.value)} className={fieldInput} />
          </div>
          {!usuario && <><div>
            <label htmlFor="beca-field-23" className={fieldLabel}>Contraseña *</label>
            <input id="beca-field-23" type="password" autoComplete="new-password" required minLength={8} maxLength={72} value={password} onChange={e => setPassword(e.target.value)} className={fieldInput} />
          </div>
          <div>
            <label htmlFor="beca-field-24" className={fieldLabel}>Rol *</label>
            <select id="beca-field-24" value={idRol} onChange={e => setIdRol(e.target.value)} className={fieldInput}>
              <option value="2">STUDENT</option>
              <option value="1">ADMIN</option>
            </select>
          </div></>}
          <div className="flex justify-end gap-3 pt-2">
            <button type="button" disabled={loading} onClick={onClose} className={buttonSecondary}>Cancelar</button>
            <button type="submit" disabled={loading} className={buttonPrimary}>
              {loading ? (usuario ? 'Guardando…' : 'Creando…') : (usuario ? 'Guardar cambios' : 'Crear usuario')}
            </button>
          </div>
          </fieldset>
        </form>
    </AdminDialog>
  );
}
