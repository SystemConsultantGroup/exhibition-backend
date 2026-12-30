package kr.ac.skku.scg.exhibition.global.tenant;

import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import kr.ac.skku.scg.exhibition.global.config.SecurityConfig;
import kr.ac.skku.scg.exhibition.global.config.WebConfig;
import kr.ac.skku.scg.exhibition.global.error.ApiExceptionHandler;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(controllers = InternalDomainController.class)
@Import({SecurityConfig.class, ApiExceptionHandler.class, WebConfig.class})
class InternalDomainControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private DomainVerificationService domainVerificationService;

    @MockitoBean
    private ExhibitionDomainCacheService exhibitionDomainCacheService;

    @Test
    void verifyDomain_returnsOkForRegisteredDomainWithoutOriginHeader() throws Exception {
        when(domainVerificationService.isRegisteredForTls("custom.skku.edu")).thenReturn(true);

        mockMvc.perform(get("/internal/verify-domain").param("domain", "custom.skku.edu"))
                .andExpect(status().isOk());
    }

    @Test
    void verifyDomain_returnsNotFoundForUnregisteredDomain() throws Exception {
        when(domainVerificationService.isRegisteredForTls("unknown.skku.edu")).thenReturn(false);

        mockMvc.perform(get("/internal/verify-domain").param("domain", "unknown.skku.edu"))
                .andExpect(status().isNotFound());
    }

    @Test
    void verifyDomain_returnsNotFoundWhenForwardedFromExternalGateway() throws Exception {
        when(domainVerificationService.isRegisteredForTls("custom.skku.edu")).thenReturn(true);

        mockMvc.perform(get("/internal/verify-domain")
                        .header("X-Envoy-External-Address", "203.0.113.10")
                        .param("domain", "custom.skku.edu"))
                .andExpect(status().isNotFound());
    }
}
