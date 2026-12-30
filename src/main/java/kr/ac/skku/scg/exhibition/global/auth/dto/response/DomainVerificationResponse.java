package kr.ac.skku.scg.exhibition.global.auth.dto.response;

/** 인증 토큰 핸드오프 대상 도메인의 허용 여부를 반환한다. */
public record DomainVerificationResponse(
        String domain,
        boolean allowed
) {
}
