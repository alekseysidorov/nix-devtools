{
  lib,
  rustPlatform,
  fetchCrate,
}:
rustPlatform.buildRustPackage rec {
  pname = "diplomat-tool";
  version = "0.17.0";

  src = fetchCrate {
    inherit pname version;
    hash = "sha256-Hmlal9nboCfhCTaspVx1NfnFvtGq80LoIxTopXqMiuo=";
  };

  cargoHash = "sha256-5ONXTumsnu8jT6YmOI3UMC3bJO8MzLq+C00vLyN7g7w=";

  meta = {
    description = "Tool for generating FFI bindings for various languages";
    homepage = "https://github.com/rust-diplomat/diplomat";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "diplomat-tool";
    maintainers = [ lib.maintainers.alekseysidorov ];
  };
}
