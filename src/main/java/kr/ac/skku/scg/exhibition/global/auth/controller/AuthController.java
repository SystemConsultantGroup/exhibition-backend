package kr.ac.skku.scg.exhibition.global.auth.controller;

import jakarta.validation.Valid;
import kr.ac.skku.scg.exhibition.global.auth.dto.request.KakaoLoginRequest;
import kr.ac.skku.scg.exhibition.global.auth.dto.request.RefreshTokenRequest;
import kr.ac.skku.scg.exhibition.global.auth.dto.request.RegisterRequest;
import kr.ac.skku.scg.exhibition.global.auth.dto.response.AuthTokenResponse;
import kr.ac.skku.scg.exhibition.global.auth.dto.response.DomainVerificationResponse;
import kr.ac.skku.scg.exhibition.global.auth.resolver.AuthenticatedUser;
import kr.ac.skku.scg.exhibition.global.auth.resolver.CurrentUser;
import kr.ac.skku.scg.exhibition.global.auth.service.AuthService;
import kr.ac.skku.scg.exhibition.global.tenant.DomainVerificationService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
public class AuthController {

    private final AuthService authService;
    private final DomainVerificationService domainVerificationService;

    public AuthController(AuthService authService, DomainVerificationService domainVerificationService) {
        this.authService = authService;
        this.domainVerificationService = domainVerificationService;
    }

    /** OAuth 로그인 후 토큰을 전달할 대상 도메인이 등록된 전시 도메인인지 확인한다. */
    @GetMapping("/verify-domain")
    public ResponseEntity<DomainVerificationResponse> verifyDomain(
            @RequestParam(name = "domain", required = false) String domain) {
        String normalized = domainVerificationService.normalizePublicDomain(domain).orElse("");
        boolean allowed = domainVerificationService.isAllowedForAuthHandoff(domain);
        return ResponseEntity.ok(new DomainVerificationResponse(normalized, allowed));
    }

    @PostMapping("/kakao/login")
    public ResponseEntity<AuthTokenResponse> kakaoLogin(@Valid @RequestBody KakaoLoginRequest request) {
        return ResponseEntity.ok(authService.loginWithKakao(request.code(), request.redirectUri()));
    }

    @PostMapping("/refresh")
    public ResponseEntity<AuthTokenResponse> refresh(@Valid @RequestBody RefreshTokenRequest request) {
        return ResponseEntity.ok(authService.refresh(request.refreshToken()));
    }

    @PostMapping("/register")
    public ResponseEntity<Void> register(@CurrentUser AuthenticatedUser currentUser,
            @Valid @RequestBody RegisterRequest request) {
        authService.register(currentUser.id(), request);
        return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
    }
}
