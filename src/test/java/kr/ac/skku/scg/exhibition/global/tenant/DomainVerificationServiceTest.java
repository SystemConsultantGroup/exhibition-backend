package kr.ac.skku.scg.exhibition.global.tenant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;

import java.util.Optional;
import java.util.UUID;
import kr.ac.skku.scg.exhibition.exhibition.domain.ExhibitionEntity;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class DomainVerificationServiceTest {

    @Mock
    private ExhibitionDomainCacheService cacheService;

    private DomainVerificationService service;

    @BeforeEach
    void setUp() {
        service = new DomainVerificationService(cacheService);
    }

    @Test
    void isRegisteredForTls_normalizesCaseAndTrailingDot() {
        ExhibitionEntity exhibition = new ExhibitionEntity(UUID.randomUUID(), "swgp", "전시");
        when(cacheService.findByDomain("custom.skku.edu")).thenReturn(Optional.of(exhibition));

        assertThat(service.isRegisteredForTls("  CUSTOM.SKKU.EDU. ")).isTrue();
        assertThat(service.isAllowedForAuthHandoff("custom.skku.edu")).isTrue();
    }

    @Test
    void isRegisteredForTls_returnsFalseForUnregisteredDomain() {
        when(cacheService.findByDomain("unknown.skku.edu")).thenReturn(Optional.empty());

        assertThat(service.isRegisteredForTls("unknown.skku.edu")).isFalse();
        assertThat(service.isAllowedForAuthHandoff("unknown.skku.edu")).isFalse();
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "",
            "   ",
            "localhost",
            "127.0.0.1",
            "115.145.134.232",
            "https://custom.skku.edu",
            "custom.skku.edu:443",
            "custom.skku.edu/path",
            "*.exhibition.scg.sh",
            "-bad.example.com",
            "bad-.example.com",
            "bad..example.com"
    })
    void invalidOrNonPublicDomains_rejectedWithoutCacheLookup(String invalidDomain) {
        assertThat(service.isRegisteredForTls(invalidDomain)).isFalse();
        assertThat(service.isAllowedForAuthHandoff(invalidDomain)).isFalse();
        verifyNoInteractions(cacheService);
    }
}
