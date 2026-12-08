#include <openssl/ssl.h>
#include <openssl/obj_mac.h>

/* Scan-only fixture; do not use in production. */
void configure_group_list(SSL_CTX *ctx) {
    /* Given a classical string list, when scanned, then report 001701. */
    SSL_CTX_set1_groups_list(ctx, "X25519:P-256");
}

void configure_numeric_groups(SSL_CTX *ctx) {
    int groups[] = {NID_X25519, NID_X9_62_prime256v1};
    /* Given an explicit numeric array, when scanned, then report 001702. */
    SSL_CTX_set1_groups(ctx, groups, 2);
}
