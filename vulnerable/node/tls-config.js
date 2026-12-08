const tls = require('tls');

// Given a TLS 1.2 cap, when scanned, then report 001732.
// Scan-only fixture: do not call in production.
function createContext() {
  return tls.createSecureContext({maxVersion: 'TLSv1.2'});
}
module.exports = {createContext};
