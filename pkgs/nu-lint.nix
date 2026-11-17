{
  lib,
  makeRustPlatform,
  fetchCrate,
  rust-bin,
  pkg-config,
  stdenvNoCC,
  libgit2,
  sqlite,
  zlib,
}:
let
  # nu-parser 0.116 requires Rust 1.96.1, and nu-lint uses
  # `Option::map_or_default`, which is not available in the 1.95 toolchain
  # shipped by the pinned nixpkgs.
  rustToolchain = rust-bin.stable."1.99.1".minimal;

  rustPlatform = makeRustPlatform {
    cargo = rustToolchain;
    rustc = rustToolchain;
  };
in
rustPlatform.buildRustPackage rec {
  pname = "nu-lint";
  version = "1.9.2";

  src = fetchCrate {
    inherit pname version;
    hash = "sha256-flAmuTCkILEQ0mjV1HLpvJCc7y2XNVGOqW512CpV8qU=";
  };

  cargoHash = "sha256-VTZRMxFMO4u6WyRdmH4OxagruPLoGwz3neFX0Yp7Xmk=";

  nativeBuildInputs = [
    pkg-config
  ]
  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
    # Avoids "couldn't find any valid shared libraries matching: ['libclang.dylib']" error on darwin in sandbox mode.
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    libgit2
    sqlite
    zlib
  ];

  doInstallCheck = true;

  meta = {
    description = "Linter for Nu shell scripts that helpfully suggests improvements";
    homepage = "https://codeberg.org/wvhulle/nu-lint";
    license = lib.licenses.mit;
    mainProgram = "nu-lint";
    maintainers = [ lib.maintainers.alekseysidorov ];
  };
}
