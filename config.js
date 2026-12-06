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
    allowedCommands: [
        // GPG-verified repo scripts via run-signed
        '^run-signed \\.renovate/[A-Za-z0-9._-]+\\.(sh|nu)( [A-Za-z0-9._-]+)*$',
        // bundled script that pins ByteZ1337/setup-nix tarball hashes
        '^setup-nix-hash (lix|nix) [0-9]+\\.[0-9]+\\.[0-9]+$',
    ],
    allowedUnsafeExecutions: [],
    dockerMaxPages: 10,
};
