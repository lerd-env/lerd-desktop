'use strict'

const test = require('node:test')
const assert = require('node:assert')
const { browserUserAgent } = require('../src/useragent')

const CHROME = 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko)'

test('the Electron token is dropped and the rest is kept', () => {
  assert.strictEqual(
    browserUserAgent(`${CHROME} Lerd/0.2.10 Chrome/150.0.0.0 Electron/45.6.0 Safari/537.36`),
    `${CHROME} Lerd/0.2.10 Chrome/150.0.0.0 Safari/537.36`,
  )
})

test('a prerelease Electron version is dropped whole', () => {
  assert.strictEqual(browserUserAgent('Chrome/150.0.0.0 Electron/46.0.0-beta.1 Safari/537.36'), 'Chrome/150.0.0.0 Safari/537.36')
})

test('a user agent without the token is unchanged', () => {
  assert.strictEqual(browserUserAgent(`${CHROME} Chrome/150.0.0.0 Safari/537.36`), `${CHROME} Chrome/150.0.0.0 Safari/537.36`)
})
