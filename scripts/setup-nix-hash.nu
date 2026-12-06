#!/usr/bin/env nu

const VERSION = '^\d+\.\d+\.\d+$'
const WORKFLOWS = ".github/workflows/*.{yml,yaml}"

def main [impl: string, version: string] {
    let base = match $impl {
        "lix" => "https://releases.lix.systems/lix"
        "nix" => "https://releases.nixos.org/nix"
        _ => { error make {msg: $"unknown implementation ($impl)"} }
    }
    if $version !~ $VERSION {
        error make {msg: $"unexpected version ($version)"}
    }

    let name = $"($impl)-($version)-x86_64-linux.tar.xz"
    let url = $"($base)/($impl)-($version)/($name)"

    # renovate runs this once per matched step, only download once per branch
    let cache = $env.TMPDIR? | default /tmp | path join $"setup-nix-hash-($name).sha256"
    let hash = if ($cache | path exists) {
        open --raw $cache | str trim
    } else {
        let hash = http get --raw $url | hash sha256
        let published = http get --raw $"($url).sha256" | into string | str trim | split row " " | first
        if $hash != $published {
            error make {msg: $"($name): downloaded ($hash), published ($published)"}
        }
        $hash | save --force $cache
        $hash
    }

    let pattern = $"\(implementation: ($impl)\\s+version: ($version | str replace --all '.' '\.')\\s+sha256: \)[0-9a-f]{64}"
    let changed = glob $WORKFLOWS | where {|file| (open --raw $file) =~ $pattern } | each {|file|
        open --raw $file | str replace --all --regex $pattern ('${1}' + $hash) | save --force $file
        $file
    }
    if ($changed | is-empty) {
        error make {msg: $"no setup-nix step pins ($impl) ($version)"}
    }
    print $"($name) ($hash): ($changed | path basename | str join ', ')"
}
