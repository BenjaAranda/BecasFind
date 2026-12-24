package com.becasfind.api.controllers;

import com.becasfind.api.models.dtos.ApiResponse;
import com.becasfind.api.models.dtos.PublicBecaDTO;
import com.becasfind.api.models.dtos.PublicBecaDetailDTO;
import com.becasfind.api.models.dtos.BecaDTO;
import com.becasfind.api.models.dtos.BecaDetailDTO;
import com.becasfind.api.models.dtos.BecaRequest;
import com.becasfind.api.models.dtos.BecaSearchRequest;
import com.becasfind.api.models.dtos.DatoFaltante;
import com.becasfind.api.models.dtos.EstadoPostulacion;
import com.becasfind.api.models.dtos.FiltroAdminBecas;
import com.becasfind.api.models.dtos.InformacionFicha;
import com.becasfind.api.models.dtos.FiltrosBecaDTO;
import com.becasfind.api.models.dtos.ResumenAdminBecasDTO;
import com.becasfind.api.models.dtos.ImportResultDTO;
import com.becasfind.api.services.BecaImportService;
import com.becasfind.api.services.BecaService;
import com.becasfind.api.services.CustomUserDetailsService;
import jakarta.validation.Valid;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.security.Principal;

@RestController
@RequestMapping("/api/becas")
public class BecaController {

    private final BecaService becaService;
    private final BecaImportService becaImportService;
    private final CustomUserDetailsService customUserDetailsService;

    public BecaController(BecaService becaService,
                          BecaImportService becaImportService,
                          CustomUserDetailsService customUserDetailsService) {
        this.becaService = becaService;
        this.becaImportService = becaImportService;
        this.customUserDetailsService = customUserDetailsService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<Page<PublicBecaDTO>>> findAll(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        PageRequest pageable = PageRequest.of(page, size, Sort.by("fechaCierrePostulacion").ascending());
        Page<BecaDTO> becas = becaService.buscarBecas(null, null, null, null, null, null, null, null, pageable);
        return ResponseEntity.ok(ApiResponse.success(becas.map(PublicBecaDTO::from), "Becas recuperadas exitosamente"));
    }

    @PostMapping("/catalogo/buscar")
    public ResponseEntity<ApiResponse<Page<PublicBecaDTO>>> buscarCatalogo(@Valid @RequestBody BecaSearchRequest request) {
        var becas = becaService.buscarPublicas(request, false,
                PageRequest.of(request.getPage() == null ? 0 : request.getPage(), request.getSize() == null ? 12 : request.getSize()));
        return ResponseEntity.ok(ApiResponse.success(becas.map(PublicBecaDTO::from), "Catálogo público de becas"));
    }

    @GetMapping("/catalogo/filtros")
    public ResponseEntity<ApiResponse<FiltrosBecaDTO>> filtrosPublicos(
            @RequestParam(defaultValue = "false") boolean abiertas,
            @RequestParam(defaultValue = "false") boolean estatales) {
        return ResponseEntity.ok(ApiResponse.success(becaService.filtrosPublicos(abiertas, estatales), "Opciones de búsqueda"));
    }

    @GetMapping("/catalogo/{id}")
    public ResponseEntity<ApiResponse<PublicBecaDetailDTO>> detalleCatalogo(@PathVariable java.util.UUID id) {
        return ResponseEntity.ok(ApiResponse.success(PublicBecaDetailDTO.from(becaService.findCatalogoByPublicId(id)), "Ficha del catálogo"));
    }

    @GetMapping("/recomendadas")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Page<PublicBecaDTO>>> recomendar(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            Principal principal) {
        PageRequest pageable = PageRequest.of(page, size, Sort.by("fechaCierrePostulacion").ascending());
        Page<BecaDTO> becas = becaService.recomendarBecas(principal.getName(), pageable);
        return ResponseEntity.ok(ApiResponse.success(becas.map(PublicBecaDTO::from), "Becas recomendadas para tu perfil"));
    }

    @GetMapping("/administracion")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Page<BecaDTO>>> listarAdministracion(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String query,
            @RequestParam(required = false) EstadoPostulacion estado,
            @RequestParam(required = false) Boolean publicada,
            @RequestParam(required = false) Boolean activa,
            @RequestParam(required = false) Integer cierraEnDias,
            @RequestParam(required = false) Long regionId,
            @RequestParam(required = false) Long idTipoBeca,
            @RequestParam(required = false) Long idInstitucion,
            @RequestParam(required = false) Long idTipoInstitucion,
            @RequestParam(required = false) DatoFaltante falta,
            @RequestParam(required = false) InformacionFicha informacion) {
        var filtro = new FiltroAdminBecas(query, estado, publicada, activa, cierraEnDias, regionId, idTipoBeca,
                idInstitucion, idTipoInstitucion, falta, informacion);
        var becas = becaService.listarAdministracion(filtro, PageRequest.of(page, size));
        return ResponseEntity.ok(ApiResponse.success(becas, "Listado administrativo de becas"));
    }

    @GetMapping("/administracion/resumen")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<ResumenAdminBecasDTO>> resumenAdministracion() {
        return ResponseEntity.ok(ApiResponse.success(becaService.resumenAdministracion(), "Resumen administrativo de becas"));
    }

    @ExceptionHandler({org.springframework.web.method.annotation.MethodArgumentTypeMismatchException.class,
            org.springframework.http.converter.HttpMessageNotReadableException.class})
    public ResponseEntity<ApiResponse<Void>> invalidRequest() {
        return ResponseEntity.badRequest().body(ApiResponse.error(400,
                "La solicitud contiene valores o un formato no válidos"));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<PublicBecaDetailDTO>> findById(@PathVariable java.util.UUID id) {
        return ResponseEntity.ok(ApiResponse.success(PublicBecaDetailDTO.from(becaService.findByPublicId(id)), "Beca encontrada exitosamente"));
    }

    @GetMapping("/administracion/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<BecaDetailDTO>> findAdminById(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.success(becaService.findById(id), "Beca encontrada exitosamente"));
    }

    @PostMapping("/buscar")
    public ResponseEntity<ApiResponse<Page<PublicBecaDTO>>> buscar(@Valid @RequestBody BecaSearchRequest request) {
        PageRequest pageable = PageRequest.of(
                request.getPage() != null ? request.getPage() : 0,
                request.getSize() != null ? request.getSize() : 10
        );
        Page<BecaDTO> becas = becaService.buscarPublicas(request, true, pageable);
        return ResponseEntity.ok(ApiResponse.success(becas.map(PublicBecaDTO::from), "Busqueda completada exitosamente"));
    }

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<BecaDTO>> create(@Valid @RequestBody BecaRequest request, Principal principal) {
        var userDetails = customUserDetailsService.loadUserByEmail(principal.getName());
        BecaDTO beca = becaService.create(userDetails.getIdUsuario(), request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(beca, "Beca creada exitosamente"));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<BecaDTO>> update(@PathVariable Long id, @Valid @RequestBody BecaRequest request) {
        BecaDTO beca = becaService.update(id, request);
        return ResponseEntity.ok(ApiResponse.success(beca, "Beca actualizada exitosamente"));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Void>> delete(@PathVariable Long id) {
        becaService.delete(id);
        return ResponseEntity.ok(ApiResponse.success(null, "Beca eliminada exitosamente"));
    }

    @PostMapping("/importar-csv")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<ImportResultDTO>> importarCsv(@RequestParam("file") MultipartFile file) {
        ImportResultDTO result = becaImportService.importarDesdeCsv(file);
        return ResponseEntity.ok(ApiResponse.success(result,
                result.getErrores() > 0 ? "Importación rechazada: no se guardó ninguna fila." :
                "Importación completada: " + result.getCreadas() + " creadas, " +
                result.getActualizadas() + " actualizadas, 0 errores"));
    }
}
