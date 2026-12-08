import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLParameters;

// Scan-only fixture: never use this configuration in production.
public class TlsConfiguration {
    public SSLContext context() throws Exception {
        // Given a version-pinned context, when scanned, then report 001730.
        return SSLContext.getInstance("TLSv1.2");
    }

    public void configure(SSLParameters parameters) {
        // Given TLS 1.3 excluded, when scanned, then report 001731.
        parameters.setProtocols(new String[] {"TLSv1.2"});
        // Given classical-only properties, when scanned, then report 001703.
        System.setProperty("jdk.tls.namedGroups", "X25519,secp256r1");
        // Given classical-only API groups, when scanned, then report 001704.
        parameters.setNamedGroups(new String[] {"X25519", "secp256r1"});
    }
}
