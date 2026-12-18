# Intentionally vulnerable runtime selection for scanner testing only.
# Expected: check 001768, High severity, on the FROM instruction (line 4).
# No build, execution, or exploit payload is required for the SAST check.
FROM node:26.15.0-bookworm-slim

USER node
CMD ["node", "--version"]
