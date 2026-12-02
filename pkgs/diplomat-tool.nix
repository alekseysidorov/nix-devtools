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
    hash = "";
  };

  cargoHash = "";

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
