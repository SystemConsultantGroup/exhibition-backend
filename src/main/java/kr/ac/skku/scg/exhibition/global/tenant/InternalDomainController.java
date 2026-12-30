package kr.ac.skku.scg.exhibition.global.tenant;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/** 클러스터 내부 리버스 프록시(Caddy On-Demand TLS)의 도메인 검증 요청을 처리한다. */
@RestController
@RequestMapping("/internal")
public class InternalDomainController {

    private static final String ENVOY_EXTERNAL_ADDRESS_HEADER = "X-Envoy-External-Address";

    private final DomainVerificationService domainVerificationService;

    public InternalDomainController(DomainVerificationService domainVerificationService) {
        this.domainVerificationService = domainVerificationService;
    }

    /** 등록된 전시 도메인이면 200 OK, 외부 게이트웨이 경유 요청이거나 미등록 도메인이면 404 Not Found를 반환한다. */
    @GetMapping("/verify-domain")
    public ResponseEntity<Void> verifyDomain(
            HttpServletRequest request,
            @RequestParam(name = "domain", required = false) String domain
    ) {
        if (request.getHeader(ENVOY_EXTERNAL_ADDRESS_HEADER) != null) {
            return ResponseEntity.notFound().build();
        }
        if (!domainVerificationService.isRegisteredForTls(domain)) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok().build();
    }
}
