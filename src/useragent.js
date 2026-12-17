'use strict'

// browserUserAgent drops Electron's own token. A service dashboard that reads it
// takes itself for its own desktop build: Typesense Dashboard then skips the
// config.json that logs it in.
function browserUserAgent(ua) {
  return ua.replace(/ Electron\/\S+/, '')
}

module.exports = { browserUserAgent }
