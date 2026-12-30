package kr.ac.skku.scg.exhibition.global.tenant;

import java.util.Locale;
import java.util.Optional;
import java.util.regex.Pattern;
import org.springframework.stereotype.Service;

/** On-Demand TLS 및 크로스 도메인 인증 핸드오프용 전시 도메인 등록 여부를 검증한다. */
@Service
public class DomainVerificationService {

    private static final Pattern HOSTNAME_PATTERN = Pattern.compile(
            "^(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)(?:\\.(?:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?))+$"
    );
    private static final Pattern IPV4_PATTERN = Pattern.compile("^\\d{1,3}(?:\\.\\d{1,3}){3}$");

    private final ExhibitionDomainCacheService cacheService;

    public DomainVerificationService(ExhibitionDomainCacheService cacheService) {
        this.cacheService = cacheService;
    }

    /** Caddy On-Demand TLS 발급을 허용할 등록 전시 도메인인지 확인한다. */
    public boolean isRegisteredForTls(String rawDomain) {
        return normalizePublicDomain(rawDomain)
                .map(domain -> cacheService.findByDomain(domain).isPresent())
                .orElse(false);
    }

    /** OAuth 크로스 도메인 토큰 핸드오프를 허용할 등록 전시 도메인인지 확인한다. */
    public boolean isAllowedForAuthHandoff(String rawDomain) {
        return normalizePublicDomain(rawDomain)
                .map(domain -> cacheService.findByDomain(domain).isPresent())
                .orElse(false);
    }

    /** 입력 도메인 문자열을 공개 DNS 호스트명으로 정규화하고 형식을 검증한다. */
    public Optional<String> normalizePublicDomain(String rawDomain) {
        if (rawDomain == null || rawDomain.isBlank()) {
            return Optional.empty();
        }

        String normalized = rawDomain.trim().toLowerCase(Locale.ROOT);
        if (normalized.endsWith(".")) {
            normalized = normalized.substring(0, normalized.length() - 1);
        }

        if (normalized.isEmpty() || normalized.length() > 253) {
            return Optional.empty();
        }
        if (IPV4_PATTERN.matcher(normalized).matches()) {
            return Optional.empty();
        }
        if (!HOSTNAME_PATTERN.matcher(normalized).matches()) {
            return Optional.empty();
        }

        return Optional.of(normalized);
    }
}
