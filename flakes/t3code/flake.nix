{
  description = "T3 Code desktop and CLI from the same upstream release";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      version = "0.1.16";
      release = "https://github.com/pingdotgg/t3code/releases/download/v${version}";
      app = {
        pname = "t3code";
        inherit version;
        src = pkgs.fetchurl {
          url = "${release}/T3-Code-x86_64.AppImage";
          sha256 = "a2ac3008b3335247ec097d3e09d08caf43ce7187fd40f46f930f0d4e4313c8de";
        };
      };
      contents = pkgs.appimageTools.extractType2 app;
      desktop = pkgs.appimageTools.wrapType2 (app // {
        extraInstallCommands = ''
          ln -s t3code "$out/bin/t3code-desktop"
          install -Dm644 ${contents}/t3code.desktop "$out/share/applications/t3code.desktop"
          substituteInPlace "$out/share/applications/t3code.desktop" \
            --replace-fail "Exec=AppRun" "Exec=t3code-desktop"
          cp -r ${contents}/usr/share/icons "$out/share/"
        '';
        extraBwrapArgs = [ "--setenv" "T3CODE_TELEMETRY_ENABLED" "false" ];
      });
      cli = pkgs.stdenv.mkDerivation {
        pname = "t3";
        inherit version;
        src = pkgs.fetchurl {
          url = "${release}/t3-${version}-linux-x64.tar.gz";
          sha256 = "f1ba7ef3a640126cfdffd328e2ddbc3d634aa251189889f10b2242a481d413ca";
        };
        nativeBuildInputs = [ pkgs.autoPatchelfHook pkgs.makeWrapper ];
        buildInputs = [ pkgs.stdenv.cc.cc.lib pkgs.vulkan-loader ];
        dontStrip = true;
        installPhase = ''
          mkdir -p "$out/libexec/t3" "$out/bin"
          # NixOS uses the glibc variants bundled alongside these musl addons.
          rm -r node_modules/@koromix/koffi-linux-x64/musl_x64 \
            node_modules/@yuuang/ffi-rs-linux-x64-musl
          cp -r . "$out/libexec/t3/"
          makeWrapper "$out/libexec/t3/t3" "$out/bin/t3" \
            --set-default T3CODE_TELEMETRY_ENABLED false
        '';
        meta.mainProgram = "t3";
      };
    in {
      packages.${system} = { inherit desktop cli; default = desktop; };
    };
}
