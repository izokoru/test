#!/bin/sh
# Scan-only fixture: do not execute.
# Given a classical-only JVM flag, when scanned, then report 001705.
exec java -Djdk.tls.namedGroups=X25519,secp256r1 -jar application.jar
