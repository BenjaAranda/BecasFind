import { lazy, Suspense } from 'react';
import { BrowserRouter, Route } from 'react-router-dom';
import AnimatedRoutes from './components/router/AnimatedRoutes';
import PageUrl from './components/router/PageUrl';
import { AuthProvider } from './context/AuthContext';
import { ProtectedRoute } from './components/router/ProtectedRoute';
import { AdminRoute } from './components/router/AdminRoute';
import LandingPage from './pages/LandingPage';
import LoginPage from './pages/LoginPage';
import RegisterPage from './pages/RegisterPage';
import ForgotPasswordPage from './pages/ForgotPasswordPage';
import ResetPasswordPage from './pages/ResetPasswordPage';
import SearchPage from './pages/SearchPage';
import BecaDetailPage from './pages/BecaDetailPage';
import ProfilePage from './pages/ProfilePage';
import FavoritosPage from './pages/FavoritosPage';
import { buttonPrimary } from './components/ui/styles';

/** Una pestaña abierta desde antes de publicar una versión nueva pide un archivo que ya no existe. */
const AdminUnavailable = () => <main className="p-10 text-center">
  <p role="alert">No se pudo abrir el panel de administración.</p>
  <button type="button" onClick={() => window.location.reload()} className={`${buttonPrimary} mt-4`}>Recargar la página</button>
</main>;
const AdminApp = lazy(() => import('./pages/admin/AdminApp').catch(() => ({ default: AdminUnavailable })));

function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <PageUrl />
        <AnimatedRoutes>
          <Route path="/" element={<LandingPage />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/register" element={<RegisterPage />} />
          <Route path="/forgot-password" element={<ForgotPasswordPage />} />
          <Route path="/reset-password" element={<ResetPasswordPage />} />
          <Route path="/becas/:id" element={<BecaDetailPage />} />
          <Route path="/explorar" element={<SearchPage />} />
          <Route
            path="/perfil"
            element={
              <ProtectedRoute>
                <ProfilePage />
              </ProtectedRoute>
            }
          />
          <Route
            path="/favoritos"
            element={
              <ProtectedRoute>
                <FavoritosPage />
              </ProtectedRoute>
            }
          />
          <Route
            path="/admin/*"
            element={
              <AdminRoute>
                <Suspense fallback={null}><AdminApp /></Suspense>
              </AdminRoute>
            }
          />
        </AnimatedRoutes>
      </BrowserRouter>
    </AuthProvider>
  );
}

export default App;
