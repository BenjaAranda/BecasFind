import { Navigate, Route, Routes } from 'react-router-dom';
import AdminLayout from '../../components/layout/AdminLayout';
import AdminBecasPage from './AdminBecasPage';
import AdminDashboardPage from './AdminDashboardPage';
import AdminUsuariosPage from './AdminUsuariosPage';

/** Portada del panel: en el teléfono el Dashboard, en pantallas grandes la lista de becas. */
function AdminHome() {
  return <Navigate to={window.matchMedia('(min-width: 64rem)').matches ? '/admin/becas' : '/admin/dashboard'} replace />;
}

/** Todo el panel va en un archivo aparte que solo descarga quien administra. */
export default function AdminApp() {
  return <Routes>
    <Route element={<AdminLayout />}>
      <Route index element={<AdminHome />} />
      <Route path="becas" element={<AdminBecasPage />} />
      <Route path="usuarios" element={<AdminUsuariosPage />} />
      <Route path="dashboard" element={<AdminDashboardPage />} />
    </Route>
  </Routes>;
}
