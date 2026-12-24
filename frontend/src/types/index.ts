export interface User {
  idUsuario: number;
  email: string;
  nombreCompleto: string;
  rol: string;
  activo: boolean;
  creadoEn?: string;
}

export type UsuarioDTO = User;

export interface LoginRequest {
  email: string;
  password: string;
}

export interface AuthResponse {
  token: string;
  tokenType: string;
  nombreRol: string;
  nombreCompleto: string;
  email: string;
}

export interface ApiResponse<T> {
  timestamp: string;
  status: number;
  message: string;
  data: T;
}

export interface Region {
  idRegion: number;
  nombre: string;
  abreviatura: string;
}

export interface TipoBeca {
  idTipoBeca: number;
  nombre: string;
}

export interface TipoInstitucion {
  idTipoInst: number;
  nombre: string;
}

export interface Institucion {
  idInstitucion: number;
  rut: string;
  nombre: string;
  sitioWeb: string;
  contactoEmail: string;
  tipoInstitucion: TipoInstitucion | null;
}

export interface RequisitoPerfil {
  idRequisito: number;
  rshMaximoPorcentaje: number | null;
  nemMinimo: number | null;
  paesMinimo: number | null;
  esParaPrimerAnio: boolean;
  esParaCursoSuperior: boolean;
}

export interface DocumentoRequerido {
  idDocumento: number;
  nombreDocumento: string;
  esObligatorio: boolean;
}

export interface Cobertura {
  tipo: 'MONETARIA' | 'PORCENTUAL' | 'NO_MONETARIA' | 'DESCONOCIDA';
  importe?: string | null;
  moneda?: string | null;
  periodicidad?: 'UNICA' | 'MENSUAL' | 'SEMESTRAL' | 'ANUAL' | 'DESCONOCIDA' | null;
  porcentaje?: string | null;
}

export interface BecaSummary {
  estadoPostulacion?: 'ABIERTA' | 'CERRADA' | 'PROXIMA' | 'CONVOCATORIA_ANUAL' | 'FECHAS_POR_CONFIRMAR' | 'EN_REVISION';
  convocatoriaAnual?: boolean | null;
  periodoPostulacion?: string | null;
  fechaInicioPostulacion?: string | null;
  estadoActiva: boolean;
  idBeca: string;
  nombre: string;
  descripcionCorta: string;
  montoCobertura: string;
  cobertura?: Cobertura;
  fechaCierrePostulacion: string | null;
  urlOficial: string;
  nombreInstitucion: string;
  nombreTipoBeca: string;
  nombreRegion: string;
}

export interface BecaDetail {
  estadoPostulacion?: 'ABIERTA' | 'CERRADA' | 'PROXIMA' | 'CONVOCATORIA_ANUAL' | 'FECHAS_POR_CONFIRMAR' | 'EN_REVISION';
  convocatoriaAnual?: boolean | null;
  periodoPostulacion?: string | null;
  idBeca: string;
  nombre: string;
  descripcionCorta: string;
  descripcionLarga: string;
  montoCobertura: string;
  cobertura?: Cobertura;
  fechaInicioPostulacion: string;
  fechaCierrePostulacion: string | null;
  urlOficial: string;
  estadoActiva: boolean;
  institucion: Institucion | null;
  tipoBeca: TipoBeca | null;
  regiones: Region[];
  requisitoPerfil: RequisitoPerfil | null;
  documentosRequeridos: DocumentoRequerido[];
}

export interface BecaSearchRequest {
  rsh?: number | null;
  nem?: number | null;
  regionId?: number | null;
  incluirNacionales?: boolean;
  soloEstatales?: boolean;
  query?: string | null;
  idTipoBeca?: number | null;
  idInstitucion?: number | null;
  idTipoInstitucion?: number | null;
  sort?: string | null;
  page?: number;
  size?: number;
}

export interface PageResponse<T> {
  content: T[];
  totalElements: number;
  totalPages: number;
  number: number;
  size: number;
  first: boolean;
  last: boolean;
}

export interface AuthContextType {
  user: User | null;
  token: string | null;
  loading: boolean;
  login: (email: string, password: string) => Promise<void>;
  register: (nombreCompleto: string, email: string, password: string) => Promise<void>;
  logout: () => void;
  isAuthenticated: boolean;
  isAdmin: boolean;
}

export interface PerfilEstudiante {
  idPerfil: number;
  rshPorcentaje: number | null;
  nemPromedio: number | null;
  region: Region | null;
  institucion: Institucion | null;
  carreraInteres: string | null;
  esPrimerAnio: boolean;
  esCursoSuperior: boolean;
}

export interface ImportResult {
  creadas: number;
  actualizadas: number;
  omitidas?: number;
  errores: number;
  mensajesError: string[];
}

export interface AdminBecaSummary extends Omit<BecaSummary, "idBeca"> { idBeca: number; publicId: string; version?: number;
  /** Si la beca aparece hoy en el explorador público. */
  publicada?: boolean;
  /** Por qué la ficha se ve solo en este panel. */
  informacion?: InformacionFicha; motivoInformacion?: string }
export interface AdminBecaDetail extends Omit<BecaDetail, "idBeca"> { idBeca: number; version?: number }

type EstadoBeca = NonNullable<BecaSummary['estadoPostulacion']>;
export interface AdminBecaFilters {
  query?: string; estado?: string; publicada?: boolean; activa?: boolean; cierraEnDias?: number;
  regionId?: number; idTipoBeca?: number; idInstitucion?: number; idTipoInstitucion?: number; falta?: string; informacion?: string;
}
export type InformacionFicha = 'POR_COMPLETAR' | 'INSUFICIENTE';
export type DatoFaltante = 'CIERRE' | 'MONTO' | 'ENLACE' | 'DESCRIPCION';
export interface ConteoAdmin { id: number; nombre: string; total: number }
export interface AdminBecasResumen {
  total: number; publicadas: number; noPublicadas: number; activas: number; inactivas: number;
  cierranPronto: number; diasCierrePronto: number; porEstado: Record<EstadoBeca, number>;
  porCategoria: ConteoAdmin[]; porTipo: ConteoAdmin[]; porRegion: ConteoAdmin[]; porInstitucion: ConteoAdmin[];
  cierresPorMes: { mes: string; total: number }[]; datosFaltantes: Record<DatoFaltante, number>;
}
