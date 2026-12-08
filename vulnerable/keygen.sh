#!/bin/sh
# Scan-only fixture: do not execute.
# Given undersized RSA key generation, when scanned, then report 001752.
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out /tmp/fixture-key.pem
