import AdminDialog from '../../components/admin/AdminDialog';
import { useState, useEffect } from 'react';
import { adminService } from '../../services/adminService';
import type { UsuarioDTO } from '../../types';
import UsuarioForm from '../../components/admin/UsuarioForm';
import { usePageTitle } from '../../hooks/usePageTitle';
import AdminHeader from '../../components/admin/AdminHeader';
import { buttonDanger, buttonPrimary, buttonSecondary, iconButton, noticeError, panel } from '../../components/ui/styles';
import { Plus, UserX, Edit } from 'lucide-react';

const ROLES: Record<string, string> = { ADMIN: 'Administrador', STUDENT: 'Estudiante' };

export default function AdminUsuariosPage() {
  usePageTitle('Gestión de usuarios');
  const [usuarios, setUsuarios] = useState<UsuarioDTO[]>([]);
  const [loading, setLoading] = useState(true);
  const [showForm, setShowForm] = useState(false);
  const [editUsuario, setEditUsuario] = useState<UsuarioDTO | null>(null);
  const [confirmDeactivateId, setConfirmDeactivateId] = useState<number | null>(null);

  const [error, setError] = useState('');
  const [deactivateError, setDeactivateError] = useState('');
  const [deactivating, setDeactivating] = useState(false);
  const [refresh, setRefresh] = useState(0);

  useEffect(() => {
    let active = true;
    const controller = new AbortController();
    adminService.getUsuarios(controller.signal)
      .then(({ data }) => { if (active) { setUsuarios(data.data); setError(''); } })
      .catch(() => { if (active) { setUsuarios([]); setError('No se pudieron cargar los usuarios.'); } })
      .finally(() => { if (active) setLoading(false); });
    return () => { active = false; controller.abort(); };
  }, [refresh]);

  const reload = () => { setLoading(true); setRefresh(v => v + 1); };

  const handleDeactivate = async () => {
    if (!confirmDeactivateId || deactivating) return;
    setDeactivating(true);
    setDeactivateError('');
    try {
      await adminService.deactivateUsuario(confirmDeactivateId);
      setConfirmDeactivateId(null);
      reload();
    } catch { setDeactivateError('No se pudo desactivar el usuario. Puedes reintentar.'); }
    finally { setDeactivating(false); }
  };

  const handleFormSave = () => {
    setShowForm(false);
    reload();
  };

  const formatDate = (d?: string) => d ? new Date(d).toLocaleDateString('es-CL') : '-';

  return (
    <>
      <AdminHeader title="Gestión de usuarios" count={`${usuarios.length} ${usuarios.length === 1 ? 'usuario registrado' : 'usuarios registrados'}`} actions={
        <button type="button" onClick={() => { setEditUsuario(null); setShowForm(true); }} className={buttonPrimary}><Plus aria-hidden="true" className="size-4" />Nuevo usuario</button>} />
      <div className="mx-auto max-w-7xl px-4 py-6 sm:px-6">
      {error && <p role="alert" className={`${noticeError} mb-4`}>{error} <button onClick={reload} className="underline">Reintentar</button></p>}
      {loading ? (
        <div className="space-y-3">
          {Array.from({ length: 3 }).map((_, i) => (
            <div key={i} className="h-16 animate-pulse rounded-2xl bg-surface-muted motion-reduce:animate-none" />
          ))}
        </div>
      ) : (
        <div className={`${panel} relative overflow-x-auto`}>
          <table className="w-full text-sm">
            <thead>
              <tr className="border-b border-hairline text-left">
                <th className="w-full px-3 py-3 sm:px-5 text-xs font-medium text-body md:w-auto">Nombre</th>
                <th className="px-3 py-3 sm:px-5 text-xs font-medium text-body hidden md:table-cell">Email</th>
                <th className="px-3 py-3 sm:px-5 text-xs font-medium text-body hidden md:table-cell">Rol</th>
                <th className="px-3 py-3 sm:px-5 text-xs font-medium text-body hidden lg:table-cell">Creado</th>
                <th className="px-3 py-3 sm:px-5 text-xs font-medium text-body">Estado</th>
                <th className="px-3 py-3 sm:px-5 text-xs font-medium text-body min-w-24"><span className="sr-only">Acciones</span></th>
              </tr>
            </thead>
            <tbody className="divide-y divide-hairline">
              {usuarios.map(u => (
                <tr key={u.idUsuario} className="transition-colors hover:bg-canvas-soft">
                  <td className="px-3 py-3 sm:px-5 font-medium text-ink-deep">{u.nombreCompleto}
                    {/* En el celular, correo y rol van bajo el nombre para que las acciones queden a la vista. */}
                    <span className="mt-0.5 block text-xs font-normal text-body wrap-anywhere md:hidden">{u.email}<br />{ROLES[u.rol] ?? u.rol}</span></td>
                  <td className="px-3 py-3 sm:px-5 text-body hidden md:table-cell">{u.email}</td>
                  <td className="hidden px-3 py-3 sm:px-5 md:table-cell">
                    <span className={`text-sm ${u.rol === 'ADMIN' ? 'font-medium text-ink-deep' : 'text-body'}`}>
                      {ROLES[u.rol] ?? u.rol}
                    </span>
                  </td>
                  <td className="px-3 py-3 sm:px-5 text-body hidden lg:table-cell">{formatDate(u.creadoEn)}</td>
                  <td className="px-3 py-3 sm:px-5">
                    <span className={`inline-flex h-7 items-center gap-1.5 rounded-full px-2.5 text-xs font-semibold ring-1 ring-inset ${u.activo ? 'bg-open-wash text-open ring-open/30' : 'bg-surface-muted text-slate-700 ring-slate-400/35'}`}>
                      {u.activo ? 'Activo' : 'Inactivo'}
                    </span>
                  </td>
                  <td className="px-3 py-3 sm:px-5">
                    {u.activo && (
                      <div className="flex justify-end">
                      <button aria-label={`Editar ${u.nombreCompleto}`} onClick={() => { setEditUsuario(u); setShowForm(true); }}
                        className={`${iconButton} hover:bg-primary-wash hover:text-primary`}>
                        <Edit className="w-4 h-4" />
                      </button>
                      <button
                        aria-label={`Desactivar ${u.nombreCompleto}`} onClick={() => { setDeactivateError(''); setConfirmDeactivateId(u.idUsuario); }}
                        className={`${iconButton} hover:bg-danger-wash hover:text-danger`}
                        title="Desactivar usuario"
                      >
                        <UserX className="w-4 h-4" />
                      </button>
                      </div>
                    )}
                  </td>
                </tr>
              ))}
              {usuarios.length === 0 && (
                <tr><td colSpan={6} className="px-4 py-8 text-center text-body">No hay usuarios registrados</td></tr>
              )}
            </tbody>
          </table>
        </div>
      )}

      {showForm && <UsuarioForm usuario={editUsuario} onClose={() => setShowForm(false)} onSave={handleFormSave} />}

      {confirmDeactivateId && (
        <AdminDialog title="¿Desactivar este usuario?" busy={deactivating} onClose={() => setConfirmDeactivateId(null)}>
          <p className="text-sm leading-relaxed text-body">No podrá iniciar sesión.</p>
          {deactivateError && <p role="alert" className={`${noticeError} mt-3`}>{deactivateError}</p>}
          <div className="mt-5 flex justify-end gap-2">
            <button type="button" disabled={deactivating} onClick={() => setConfirmDeactivateId(null)} className={buttonSecondary}>Cancelar</button>
            <button type="button" disabled={deactivating} onClick={handleDeactivate} className={buttonDanger}>Desactivar</button>
          </div>
        </AdminDialog>
      )}
      </div>
    </>
  );
}
