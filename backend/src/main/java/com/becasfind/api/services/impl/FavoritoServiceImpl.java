package com.becasfind.api.services.impl;

import com.becasfind.api.models.dtos.BecaDTO;
import com.becasfind.api.models.entities.Beca;
import com.becasfind.api.models.entities.BecaFavorita;
import com.becasfind.api.models.entities.BecaFavoritaId;
import com.becasfind.api.models.entities.Usuario;
import com.becasfind.api.repositories.BecaFavoritaRepository;
import com.becasfind.api.repositories.BecaRepository;
import com.becasfind.api.repositories.UsuarioRepository;
import com.becasfind.api.services.FavoritoService;
import jakarta.persistence.EntityNotFoundException;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.LockModeType;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class FavoritoServiceImpl implements FavoritoService {

    @PersistenceContext
    private EntityManager entityManager;

    private static final Logger log = LoggerFactory.getLogger(FavoritoServiceImpl.class);

    private final BecaFavoritaRepository becaFavoritaRepository;
    private final BecaRepository becaRepository;
    private final UsuarioRepository usuarioRepository;
    private final com.becasfind.api.services.CatalogoPublico catalogoPublico;

    public FavoritoServiceImpl(BecaFavoritaRepository becaFavoritaRepository,
                               BecaRepository becaRepository,
                               UsuarioRepository usuarioRepository, com.becasfind.api.services.CatalogoPublico catalogoPublico) {
        this.becaFavoritaRepository = becaFavoritaRepository;
        this.becaRepository = becaRepository;
        this.usuarioRepository = usuarioRepository;
        this.catalogoPublico = catalogoPublico;
    }

    @Override
    @Transactional
    public void guardar(String email, Long idBeca) {
        Usuario usuario = lockUsuario(email);
        Beca beca = becaRepository.findById(idBeca)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada"));
        entityManager.refresh(beca, LockModeType.PESSIMISTIC_READ);

        if (becaFavoritaRepository.existsByUsuarioIdUsuarioAndBecaIdBeca(usuario.getIdUsuario(), idBeca)) {
            log.debug("La beca {} ya es favorita del usuario {}", idBeca, email);
            return;
        }

        BecaFavorita favorita = new BecaFavorita();
        favorita.setId(new BecaFavoritaId(usuario.getIdUsuario(), idBeca));
        favorita.setUsuario(usuario);
        favorita.setBeca(beca);
        becaFavoritaRepository.save(favorita);

        log.info("Beca {} guardada como favorita para usuario {}", idBeca, email);
    }

    @Override
    @Transactional
    public void eliminar(String email, Long idBeca) {
        Usuario usuario = lockUsuario(email);

        becaFavoritaRepository.deleteByUsuarioIdUsuarioAndBecaIdBeca(usuario.getIdUsuario(), idBeca);
    }

    @Override
    @Transactional
    public void eliminar(String email, java.util.UUID publicId) {
        eliminar(email, resolvePublicId(publicId));
    }

    @Override
    @Transactional(readOnly = true)
    public boolean isFavorito(String email, java.util.UUID publicId) {
        return isFavorito(email, resolvePublicId(publicId));
    }

    private Long resolvePublicId(java.util.UUID publicId) {
        return becaRepository.findByPublicId(publicId)
                .orElseThrow(() -> new EntityNotFoundException("Beca no encontrada")).getIdBeca();
    }

    private Usuario lockUsuario(String email) {
        Usuario usuario = usuarioRepository.findByEmailAndActivoTrue(email)
                .orElseThrow(() -> new EntityNotFoundException("Usuario no encontrado"));
        entityManager.refresh(usuario, LockModeType.PESSIMISTIC_WRITE);
        if (!Boolean.TRUE.equals(usuario.getActivo())) {
            throw new EntityNotFoundException("Usuario no encontrado");
        }
        return usuario;
    }

    @Override
    @Transactional(readOnly = true)
    public List<BecaDTO> listar(String email) {
        Usuario usuario = usuarioRepository.findByEmailAndActivoTrue(email)
                .orElseThrow(() -> new EntityNotFoundException("Usuario no encontrado"));

        return becaFavoritaRepository.findByUsuarioIdUsuario(usuario.getIdUsuario())
                .stream()
                .map(fav -> {
                    Beca b = fav.getBeca();
                    var coverage = new com.becasfind.api.models.dtos.CoberturaDTO();
                    coverage.setTipo(b.getCoberturaTipo());
                    coverage.setImporte(b.getCoberturaImporte());
                    coverage.setMoneda(b.getCoberturaMoneda());
                    coverage.setPeriodicidad(b.getCoberturaPeriodicidad());
                    coverage.setPorcentaje(b.getCoberturaPorcentaje());
                    return BecaDTO.builder()
                            .estadoActiva(b.getEstadoActiva())
                            .estadoPostulacion(catalogoPublico.estado(b))
                            .convocatoriaAnual(b.getConvocatoriaAnual())
                            .periodoPostulacion(b.getPeriodoPostulacion())
                            .fechaInicioPostulacion(b.getFechaInicioPostulacion())
                            .idBeca(b.getIdBeca())
                            .publicId(b.getPublicId())
                            .nombre(b.getNombre())
                            .descripcionCorta(b.getDescripcionCorta())
                            .montoCobertura(b.getMontoCobertura())
                            .cobertura(coverage)
                            .fechaCierrePostulacion(b.getFechaCierrePostulacion())
                            .urlOficial(b.getUrlOficial())
                            .nombreInstitucion(b.getInstitucion() != null ? b.getInstitucion().getNombre() : null)
                            .nombreTipoBeca(b.getTipoBeca() != null ? b.getTipoBeca().getNombre() : null)
                            .nombreRegion(b.getRegiones() != null && !b.getRegiones().isEmpty()
                                    ? b.getRegiones().iterator().next().getNombre()
                                    : "Nacional")
                            .build();
                })
                .collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public boolean isFavorito(String email, Long idBeca) {
        Usuario usuario = usuarioRepository.findByEmailAndActivoTrue(email)
                .orElseThrow(() -> new EntityNotFoundException("Usuario no encontrado"));

        return becaFavoritaRepository.existsByUsuarioIdUsuarioAndBecaIdBeca(usuario.getIdUsuario(), idBeca);
    }
}
