/** @type {import('jest').Config} */
module.exports = {
  testEnvironment: 'node',
  roots: ['<rootDir>/tests'],
  setupFiles: ['<rootDir>/tests/setup.js'],
  setupFilesAfterEnv: ['<rootDir>/tests/teardown.js'],
  testTimeout: 30000,
  collectCoverageFrom: ['src/**/*.js', '!src/db/**'],
  coverageDirectory: 'coverage',
};
