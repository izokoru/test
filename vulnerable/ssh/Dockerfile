# Given host keys left in an image layer, when scanned, then report 001767.
# Scan only: do not build.
FROM debian:trixie
RUN apt-get update && apt-get install -y --no-install-recommends openssh-server
