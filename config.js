// Repo configs can't override anything set here that is globalOnly.
module.exports = {
    platform: 'github',
    autodiscover: true,
    autodiscoverFilter: ['xenondevs/*'],
    onboarding: false,
    requireConfig: 'required',
    // for signed commits
    platformCommit: 'enabled',
    // no runtime tool downloads
    binarySource: 'global',
    // GPG-verified repo scripts via run-signed
    allowedCommands: [
        '^run-signed \\.renovate/[A-Za-z0-9._-]+\\.(sh|nu)( [A-Za-z0-9._-]+)*$',
    ],
    allowedUnsafeExecutions: [],
    repositoryCache: 'enabled',
    cacheDir: '/cache',
    dockerMaxPages: 10,
};
