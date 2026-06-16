import capTsConfig from '@cbs-consulting/tools/eslint/cap/ts/eslint.config.mjs';

export default [
    { ignores: ['**/*.config.mjs', '**/*.config.js', './test/**', './@cds-models/**'] },
    ...(Array.isArray(capTsConfig) ? capTsConfig : [capTsConfig]),
];

// TODO: Add ignore for CAP Linting for app directory
