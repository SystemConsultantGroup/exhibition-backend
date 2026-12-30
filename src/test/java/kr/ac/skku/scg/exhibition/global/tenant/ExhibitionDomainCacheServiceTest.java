package kr.ac.skku.scg.exhibition.global.tenant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.Optional;
import java.util.UUID;
import kr.ac.skku.scg.exhibition.exhibition.domain.ExhibitionEntity;
import kr.ac.skku.scg.exhibition.exhibition.repository.ExhibitionRepository;
import kr.ac.skku.scg.exhibition.global.config.CacheConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.CacheManager;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

@SpringJUnitConfig(classes = {
        CacheConfig.class,
        ExhibitionDomainCacheService.class,
        ExhibitionDomainCacheServiceTest.TestCacheConfig.class
})
class ExhibitionDomainCacheServiceTest {

    @Configuration
    static class TestCacheConfig {
        @Bean
        CacheManager cacheManager() {
            return new ConcurrentMapCacheManager("exhibition-by-domain", "exhibition-by-id");
        }
    }

    @Autowired
    private ExhibitionDomainCacheService cacheService;

    @MockitoBean
    private ExhibitionRepository exhibitionRepository;

    @BeforeEach
    void setUp() {
        cacheService.evictAll();
    }

    @Test
    void findByDomain_doesNotCacheEmptyOptional() {
        when(exhibitionRepository.findFirstByDefaultDomainIgnoreCaseOrCustomDomainIgnoreCase(
                "new.skku.edu", "new.skku.edu"))
                .thenReturn(Optional.empty())
                .thenReturn(Optional.of(new ExhibitionEntity(UUID.randomUUID(), "new", "신규 전시")));

        assertThat(cacheService.findByDomain("new.skku.edu")).isEmpty();
        assertThat(cacheService.findByDomain("new.skku.edu")).isPresent();
        // 세 번째 호출은 캐시 히트로 리포지토리를 다시 조회하지 않아야 한다.
        assertThat(cacheService.findByDomain("new.skku.edu")).isPresent();

        verify(exhibitionRepository, times(2))
                .findFirstByDefaultDomainIgnoreCaseOrCustomDomainIgnoreCase("new.skku.edu", "new.skku.edu");
    }

    @Test
    void findById_doesNotCacheEmptyOptional() {
        UUID id = UUID.randomUUID();
        when(exhibitionRepository.findById(id))
                .thenReturn(Optional.empty())
                .thenReturn(Optional.of(new ExhibitionEntity(id, "new", "신규 전시")));

        assertThat(cacheService.findById(id)).isEmpty();
        assertThat(cacheService.findById(id)).isPresent();
        assertThat(cacheService.findById(id)).isPresent();

        verify(exhibitionRepository, times(2)).findById(id);
    }
}
